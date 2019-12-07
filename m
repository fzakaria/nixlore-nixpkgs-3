From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 13:42:22 +0000
Message-ID: <36759.c562852308@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562852308
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up on `XDG_RUNTIME_DIR` for lockfile. Something in nix build keeps setting that variable to empty. And since we run the flutter command in build, It needs to be set.

Updated
```
{ stdenv, fetchurl, git, makeWrapper}:

stdenv.mkDerivation rec {
  name = "flutter";
  version = "1.9.1+hotfix.6";
  src = fetchurl {
    url = "https://storage.googleapis.com/flutter_infra/releases/stable/linux/flutter_linux_v1.9.1+hotfix.6-stable.tar.xz";
    sha256 = "066rkw16ik6izdvx24pr8hljd9nshb7bl89r25ndf7jnrq656zxn";
  };

  buildInputs = [ git makeWrapper ];

  patchPhase = ''
    sed -i 's/"$PUB" upgrade/"$PUB" upgrade --offline/' ./bin/flutter
    #because flutter self updates itself every run but we dont have network in build phase

    sed -i "s/fs.file(fs.path.join(flutterRoot, 'bin', 'cache', 'lockfile'/fs.file(fs.path.join('\/tmp', 'flutter-${version}-lockfile'/" ./packages/flutter_tools/lib/src/cache.dart 
    #because flutter touches a lockfile every run and this cannot be in nix profile

    sed -i "s/await FlutterVersion.instance.ensureVersionFile()/\/\/&/" ./packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
    #because flutter rewrites version file every run

    patchShebangs --build ./bin/
    find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
  '';
  
  buildPhase = ''
    HOME=$PWD
    #because flutter's analytics touches home dir on every run, including the ones during build

    rm ./bin/cache/flutter_tools.stamp
    rm ./bin/cache/flutter_tools.snapshot

    ./bin/flutter --version
    #rebuild flutter_tools after we deleted snapshot and applied patches

    sed -i 's/(upgrade_flutter) 3< "$PROG_NAME"/#&/' ./bin/flutter
    #disable flutter self update/fix because nix profile is read only and there is no point, also it tries to create a lockfile

    echo ${version} >> ./version

    rm -r ./.pub-cache
  '';

  installPhase = ''
    mkdir $out
    cp -r . $out

    wrapProgram $out/bin/cache/dart-sdk/bin/pub --set DART_VM_OPTIONS "--root-certs-file=/etc/ssl/certs/ca-certificates.crt"
    wrapProgram $out/bin/flutter --set-default PUB_CACHE "\$HOME/.cache/pub" --add-flags "--no-version-check"
    #disable flutters version check because it writes to install dir
  '';
}

```
Other than that, we need to pass the `--no-version-check` flag to flutter command. Because it checks version once in a while and tries to write into install dir.

To recap. The problems with this derivation are.
* Crash outside android-studio terminal. Because flutter auto detects android studio install and tries to get its bundled java version.
* Needs `ANDROID_HOME` set. (Could this be solved by adding android sdk as a dependency and setting it in wrapProgram?)
