From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64
Date: Sun, 07 Jun 2020 17:15:20 +0000
Message-ID: <88616.rc436383324@nixpkgs.nixlore.dev>
In-Reply-To: <88616.patch.ff2e83370d70@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev> <88616.patch.ff2e83370d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616#discussion_r436383324
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
> @@ -15,12 +15,15 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ IOKit ];
>  
> +  preBuild = ''
> +    export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=gcc

Instead of using `preBuild`, I believe you can simply write 
```
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER = "gcc";
```
and the call to `mkDerivation` underlying `buildRustPackage` will interpret it as setting an environment variable for the build process.
