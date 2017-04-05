From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammu: 1.33.0 -> 1.38.2
Date: Wed, 05 Apr 2017 18:54:03 +0000
Message-ID: <24582.rc109999212@nixpkgs.nixlore.dev>
In-Reply-To: <24582.patch.c4d80e43af47@nixpkgs.nixlore.dev>
References: <24582@nixpkgs.nixlore.dev> <24582.patch.c4d80e43af47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24582#discussion_r109999212
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gammu/default.nix b/pkgs/applications/misc/gammu/default.nix
> @@ -8,16 +8,20 @@ with stdenv.lib;
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/project/gammu/gammu/${version}/gammu-${version}.tar.xz";
> -    sha256 = "18gplx1v9d70k1q86d5i4n4dfpx367g34pj3zscppx126vwhv112";
> +  src = fetchFromGitHub {
> +    owner = "gammu";
> +    repo = "gammu";
> +    rev = "49b0b19f59c740817a9582303b8814d8488dc725";

This would be better (fetch by tag name):
```
rev = version;
```
