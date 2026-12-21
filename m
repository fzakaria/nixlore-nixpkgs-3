From: "aaron-nall" <aaron-nall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.15.3 -> 0.15.4
Date: Mon, 21 Dec 2026 18:02:13 +0000
Message-ID: <580742.r6445820159@nixpkgs.nixlore.dev>
In-Reply-To: <580742@nixpkgs.nixlore.dev>
References: <580742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580742#pullrequestreview-6445820159
X-GitHub-Login: aaron-nall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this PR while working in a Claude session to fix the webrtc support, and have some information to add.

* The current head (3196602) no longer builds on master. gst-plugins-rs fails in aws-lc-sys: “AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.”  This can be fixed by adding aws-lc to the function arguments and to buildInputs, as other Rust packages have. With only this PR plus the fix on current master: 
  * x86_64-linux 54/54 test suites
  * aarch64-linux 53/53 test suites
  * aarch64-darwin 49/49 test suites

  The output links the system aws-lc.

  nixpkgs-review rev of this PR plus the fix on x86_64-linux (master 2e5cf24e8a59): 
  * 40 of 41 packages built. 
  * The one failure, mopidy-spotify, fails the same way on master without this change.

* rtc support needs libnice for tests. 
* rtc, with libnice, additionally needs more than just loopback to test two ICE peers.  The tests pass using a network namespace with a dummy interface.
    ```diff
    diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
    index ea748b0cc95c..d99924e4c25a 100644
    --- a/pkgs/development/libraries/gstreamer/rs/default.nix
    +++ b/pkgs/development/libraries/gstreamer/rs/default.nix
    @@ -30,8 +30,13 @@
     
       # only for tests
       cacert,
    +  iproute2,
    +  libnice,
    +  util-linuxMinimal,
     
       jq,
    +  runtimeShell,
    +  writeShellScript,
       writeTextFile,
       validatePkgConfig,
       testers,
    @@ -146,7 +151,6 @@ let
     
               # test failures
               "isobmff"
    -          "webrtc"
     
               "vvdec" # libvvdec not currently packaged
               "skia" # skia-bindings requires configuration to link against system libraries
    @@ -157,6 +161,7 @@ let
             ++ lib.optionals stdenv.hostPlatform.isDarwin [
               "reqwest" # tests hang on darwin
               "threadshare" # tests cannot bind to localhost on darwin
    +          "webrtc" # tests not tried on darwin
               "uriplaylistbin" # thread reqwest-internal-sync-runtime attempred to create a NULL object (in test_cache)
               "webp" # not supported on darwin (upstream crate issue)
             ]
    @@ -201,6 +206,24 @@ let
         text = lib.concatLines (lib.attrNames validPlugins);
       };
     
    +  # The webrtc tests connect two peers with ICE. libnice does not gather candidates on loopback, which is
    +  # the only interface in the build sandbox, so run these tests in a network namespace with a dummy one.
    +  testRunner = writeShellScript "gst-plugins-rs-test-runner" ''
    +    case "''${1##*/}" in
    +      webrtc-*)
    +        exec unshare --map-root-user --net ${runtimeShell} -euc '
    +          ip link set lo up
    +          ip link add dummy0 type dummy
    +          ip addr add 192.0.2.1/24 dev dummy0
    +          ip link set dummy0 up
    +          exec "$@"
    +        ' -- "$@"
    +        ;;
    +      *) exec "$@" ;;
    +    esac
    +  '';
    +  testWebrtc = stdenv.hostPlatform.isLinux && lib.elem "webrtc" selectedPlugins;
    +
       # aws-lc-rs has no pregenerated bindings for exotic platforms
       # https://aws.github.io/aws-lc-rs/platform_support.html
       # whisper requires bindgen
    @@ -281,7 +304,11 @@ stdenv.mkDerivation (finalAttrs: {
         hotdoc
       ];
     
    -  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_CFLAGS_LINK = "-fuse-ld=lld"; };
    +  env =
    +    lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_CFLAGS_LINK = "-fuse-ld=lld"; }
    +    // lib.optionalAttrs testWebrtc {
    +      "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUNNER" = testRunner;
    +    };
     
       buildInputs = [
         gstreamer
    @@ -297,6 +324,17 @@ stdenv.mkDerivation (finalAttrs: {
         gst-plugins-good
         gst-plugins-bad
         gst-plugins-ugly
    +  ]
    +  ++ lib.optionals (lib.elem "webrtc" selectedPlugins) [
    +    (lib.getLib libnice) # provides the nicesink and nicesrc elements
    +  ];
    +
    +  nativeCheckInputs = [
    +    cacert
    +  ]
    +  ++ lib.optionals testWebrtc [
    +    iproute2
    +    util-linuxMinimal # unshare
       ];
     
       mesonFlags = (map (plugin: lib.mesonEnable plugin true) selectedPlugins) ++ [
    @@ -310,10 +348,6 @@ stdenv.mkDerivation (finalAttrs: {
     
       doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     
    -  nativeCheckInputs = [
    -    cacert
    -  ];
    -
       # csound lib dir must be manually specified for it to build
       preConfigure = lib.optionalString (lib.elem "csound" selectedPlugins) ''
         export CSOUND_LIB_DIR=${lib.getLib csound}/lib
    ```
