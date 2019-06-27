From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Thu, 27 Jun 2019 14:45:51 +0000
Message-ID: <63821.rc298215720@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc298174568@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc298174568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r298215720
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -515,7 +515,7 @@
>        sddm = 175;
>        tss = 176;
>        #memcached = 177; # unused, removed 2018-01-03
> -      #ntp = 179; # unused
> +      ntp = 179;

It seems that a lot of modules are using `DynamicUser` (notice the missing s at the end) already:

```
$ git grep 'DynamicUser = true' | wc -l
45
```

Do those files that NTP writes need to persist across restarts or are they temporary files? Because if they are then it wouldn't hurt losing them.

Maybe you could also use `StateDirectory`, ` RuntimeDirectory`or `tmpfiles.d` or the likes for the temp files instead of `/var/lib/ntp`. See https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html and https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=
