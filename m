From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: make compiler usable for cross compiles
Date: Sun, 11 Nov 2018 21:02:08 +0000
Message-ID: <50223.rc232504243@nixpkgs.nixlore.dev>
In-Reply-To: <50223.patch.b46f5e1277d7@nixpkgs.nixlore.dev>
References: <50223@nixpkgs.nixlore.dev> <50223.patch.b46f5e1277d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50223#discussion_r232504243
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -133,12 +133,12 @@ stdenv.mkDerivation rec {
>  
>    GOOS = if stdenv.isDarwin then "darwin" else "linux";
>    GOARCH = if stdenv.isDarwin then "amd64"
> -           else if stdenv.targetPlatform.isi686 then "386"

This should be correct. GOARCH is the architecture that the go compiler will produce code /for/. targetPlatform is used correctly here. The stdenv.isDarwin stuff looks wrong though. We should be able to use ```targetPlatform.parsed.kernel.name``` for GOOS and a simple map for GOARCH:

```
GOOS = targetPlatform.parsed.kernel.name;
GOARCH = {
  "i686" = "386";
  "x86_64" = "amd64";
  "aarch64" = "arm64";
  "arm" = "arm";
  "armv5tel" = "arm";
  "armv6l" = "arm";
  "armv7l" = "arm";
}.${stdenv.targetPlatform.parsed.cpu.name} or (throw "Unsupported system");
```
