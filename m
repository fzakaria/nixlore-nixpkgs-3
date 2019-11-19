From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Tue, 19 Nov 2019 18:48:17 +0000
Message-ID: <72385.rc348104193@nixpkgs.nixlore.dev>
In-Reply-To: <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev> <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#discussion_r348104193
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  platform = if stdenv.isDarwin then "osx" else "linux";
> +  sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
> +  homepath = if stdenv.isDarwin then "Contents/Home" else ".";
> +
> +in stdenv.mkDerivation rec {
> +  inherit version platform sha256 homepath;
> +
> +  name = "sapmachine";

```suggestion
  pname = "sapmachine";
```
