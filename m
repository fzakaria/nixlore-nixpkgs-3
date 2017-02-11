From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgsh-unstable: Init at 2017-02-05
Date: Sat, 11 Feb 2017 09:25:16 +0000
Message-ID: <22657.rc100663904@nixpkgs.nixlore.dev>
In-Reply-To: <22657.patch.f94f863d911b@nixpkgs.nixlore.dev>
References: <22657@nixpkgs.nixlore.dev> <22657.patch.f94f863d911b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22657#discussion_r100663904
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchgit, autoconf, automake, pkgconfig,
> +  libtool, check, bison, git, gperf,
> +  perl, rsync, texinfo, help2man, gettext
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dgsh-${version}";
> +  version = "nightly-2017-02-05";

Versions can't start with a letter. This should be
```
name = "dgsh-unstable";
version = "2017-02-05";
```
See description in the [package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming) section of the Nixpkgs manual.
