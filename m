From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Tue, 13 Jun 2017 10:41:05 +0000
Message-ID: <26073.rc121641769@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc121554490@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc121554490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r121641769
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -295,6 +295,7 @@
>        aria2 = 277;
>        clickhouse = 278;
>        rslsync = 279;
> +      piwik = 280;

My initial thought was so that the whole `dataDir` folder `/var/lib/piwik` can be easily restored from a backup, e.g. after a failure that needed a reinstall or on another machine.

In the meantime I learned that actually only a single file, `/var/lib/piwik/config/config.ini.php` needs to be backed up. It's probably easy enough to fix uid+gid for a single file manually on restores, so I guess it's not *that* required anymore. Nothing in the code depends on it, I could simply remove the static assignment again.

This is my first nixpkg package, could you tell me more about in which cases and for what purposes it's considered good pratice to use static ids, and in which it isn't?
