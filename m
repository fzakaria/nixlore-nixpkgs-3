From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] file: fix download url for CVE-2019-18218
Date: Sun, 26 Jan 2020 13:09:22 +0000
Message-ID: <78479.rc370997550@nixpkgs.nixlore.dev>
In-Reply-To: <78479.patch.5c39e8c8adba@nixpkgs.nixlore.dev>
References: <78479@nixpkgs.nixlore.dev> <78479.patch.5c39e8c8adba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78479#discussion_r370997550
X-GitHub-Login: nh2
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

@risicle I suspect this URL is wrong here.

It does not return the same [contents](https://release.debian.org/proposed-updates/stretch_diffs/file_5.30-1+deb9u3.debdiff) as the other 2 URLs; instead of being a diff on the `file` source, it is a diff on a debian package, thus the actual source patch being a diff-of-diffs.

I suspect that your test from the PR description

> ```
>   a = (fetchpatch {
>     name = "CVE-2019-18218.patch";
>     urls = [
>       "https://release.debian.org/proposed-updates/stretch_diffs/file_5.30-1+deb9u3.debdiff"
>     ];
>     sha256 = "1i22y91yndc3n2p2ngczp1lwil8l05sp8ciicil74xrc5f91y6mj";
>   });
> ```

is ineffective because it already is a fixed-output derivation.
