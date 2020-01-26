From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] file: fix download url for CVE-2019-18218
Date: Sun, 26 Jan 2020 20:37:25 +0000
Message-ID: <78479.rc371027665@nixpkgs.nixlore.dev>
In-Reply-To: <78479.rc370997550@nixpkgs.nixlore.dev>
References: <78479@nixpkgs.nixlore.dev> <78479.rc370997550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78479#discussion_r371027665
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -15,7 +15,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      (fetchpatch {
>        name = "CVE-2019-18218.patch";
> -      url = "https://sources.debian.org/data/main/f/file/1:5.37-6/debian/patches/cherry-pick.FILE5_37-67-g46a8443f.limit-the-number-of-elements-in-a-vector-found-by-oss-fuzz.patch";
> +      urls = [
> +        "https://release.debian.org/proposed-updates/stretch_diffs/file_5.30-1+deb9u3.debdiff"

@nh2 There is no master PR. There, the patch in question was removed in 25fb1a02a35bf024c9d909b7629d1ca653f6cfe0.
