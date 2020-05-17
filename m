From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 17 May 2020 18:31:07 +0000
Message-ID: <88016.rc426290687@nixpkgs.nixlore.dev>
In-Reply-To: <88016.rc426272639@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev> <88016.rc426272639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#discussion_r426290687
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -3,21 +3,21 @@
> [...]
> -, curl, ffmpeg, gdk-pixbuf, libaio, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
> +, curl, ffmpeg, gdk-pixbuf, libaio, liblastfm, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
>  }:
>  
>  mkDerivation rec {
>    pname = "amarok";
> -  version = "2.9.0-20190824";
> +  version = "2.9.0-20200517";

Thanks for the heads up. I found the following verbiage [in the nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-package-naming):

>If a package is not a release but a commit from a repository, then the version part of the name *must* be the date of that (fetched) commit. The date must be in `"YYYY-MM-DD"` format. Also append `"unstable"` to the name - e.g., `"pkgname-unstable-2014-09-23"`.

I think this means I should have:

```nix
  pname = "amarok-unstable";
  version = "2020-05-17";
```

No?

Grepping through nixpkgs, I see there are a bunch of matches for `name = .*unstable"`, but also a bunch of matches for `version = "unstable-`. It would probably be good if this convention were more standardized.
