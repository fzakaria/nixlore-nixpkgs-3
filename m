From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fetch from HTTPS instead of FTP
Date: Thu, 09 Aug 2018 18:06:47 +0000
Message-ID: <44828.rc209027004@nixpkgs.nixlore.dev>
In-Reply-To: <44828.patch.cd2513ccc06a@nixpkgs.nixlore.dev>
References: <44828@nixpkgs.nixlore.dev> <44828.patch.cd2513ccc06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44828#discussion_r209027004
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
> @@ -18,7 +18,7 @@ in stdenv.mkDerivation rec {
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.csx.cam.ac.uk/pub/software/programming/pcre/pcre-${version}.tar.bz2";
> +    url = "https://ftp.pcre.org/pub/pcre/pcre-${version}.tar.bz2";
>      sha256 = "00ckpzlgyr16bnqx8fawa3afjgqxw5yxgs2l081vw23qi1y4pl1c";

```
$ nix-prefetch-url https://ftp.pcre.org/pub/pcre/pcre-8.42.tar.bz2
00ckpzlgyr16bnqx8fawa3afjgqxw5yxgs2l081vw23qi1y4pl1c
```
Looks like we should be able to just swap this without doing any rebuilds.
