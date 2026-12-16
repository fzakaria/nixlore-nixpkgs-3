From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 16 Dec 2026 10:03:59 +0000
Message-ID: <598757.rc4943980135@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4943980135
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100359.sxce0EO8hOtfe4w5i6nAtTtzMhyoYKbTXKJeP2vmWpQ@z>

> diff --git a/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix b/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
> @@ -30,18 +31,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        'target_link_libraries(''${PROJECT_NAME} PRIVATE rocprof-trace-decoder::rocprof-trace-decoder)'
>    '';
>  
>    cmakeFlags = [
>      (lib.cmakeFeature "QT_VERSION_MAJOR" "6")
>      (lib.cmakeBool "RCV_DISABLE_OPENGL" true)
> +    (lib.cmakeFeature "ROCM_PATH" "${rocprof-trace-decoder}")
> +    (lib.cmakeFeature "TRACE_DECODER_ROOT" "${rocprof-trace-decoder}")

For consistency, we should use `.outPath` here
