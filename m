From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:26:27 +0000
Message-ID: <594575.rc5066245084@nixpkgs.nixlore.dev>
In-Reply-To: <594575.rc5066234919@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.rc5066234919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066245084
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
> @@ -75,38 +75,38 @@ index 44c5306..9772d8f 100644
> [...]
>                   return 0;
> 
> --        e = strjoina("/usr/share/zoneinfo/", arg_timezone);
> +-        e = strjoina("/usr/share/zoneinfo/", c->timezone);
>  -        r = path_make_relative_parent(etc_localtime(), e, &relpath);
>  -        if (r < 0)
>  -                return r;
>  +        e = strjoina("zoneinfo/", arg_timezone);

BTW, src/nspawn/nspawn.c is also checking /usr/share/zoneinfo, so the patch should probably be extended if we want to make timezone sync works inside of NixOS containers.
