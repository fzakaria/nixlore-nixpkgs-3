From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Mon, 01 Oct 2018 06:56:37 +0000
Message-ID: <47556.rc221508014@nixpkgs.nixlore.dev>
In-Reply-To: <47556.patch.541475ff7cd0@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev> <47556.patch.541475ff7cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#discussion_r221508014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -94,7 +94,9 @@ in stdenv.mkDerivation (args // {
>    installPhase = args.installPhase or ''
>      runHook preInstall
>      mkdir -p $out/bin
> -    find target/release -maxdepth 1 -executable -type f -exec cp "{}" $out/bin \;
> +    mkdir -p $out/lib

This can be one line:

```
mkdir -p $out/bin $out/lib
```
