From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:23:55 +0000
Message-ID: <594575.rc5066234919@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066234919
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227122355.Yhh4ekihv2TDkQ6EaTW9Kt1u50rvYPHi8aimR-Dmopw@z>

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

```suggestion
+        e = strjoina("zoneinfo/", c->timezone);
```
