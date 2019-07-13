From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sat, 13 Jul 2019 13:20:00 +0000
Message-ID: <60436.rc303205272@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303205272
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +          Group = cfg.group;
> +          ExecStartPre = "-${exe} ${cfg.dataDir} --init server";
> +          ExecStart = "${exe} ${cfg.dataDir} --listen ${listenParams}";
> +          };
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = mkIf (cfg.user == "tiddlywiki") [

I agree in general but there is a technical difficulty. When I remove this condition tests for `configured` scenario fails

The path `/home/somebody/wiki/path` is `dataDir` on `configured` machine

    configured# [    8.067281] systemd-tmpfiles[514]: Detected unsafe path transition /home/somebody → /home/somebody/wiki during canonicalization of /home/somebody/wiki.
    [...]
    configured# [   14.512043] tiddlywiki[701]: Error: Error creating directory `/home/somebody/wiki/path`

As I understand 
 * tmpfiles creates folder `/home/somebody/wiki` owned by root
 * unsafe transition check fails so tmpfiles exits without creating `/home/somebody/wiki/path`
 * tiddlywiki initializes and cannot find the `/home/somebody/wiki/path`
 * tiddlywiki tries to create '/home/somebody/wiki/path' and fails because `home/somebody/wiki` is owned by root

I propose to make tmpfiles rule conditional but check whether user changed `dataDir`. 
We have to use tmpfiles only for `/var/lib/tiddlywiki` because of permissions. For other cases user should configure `dataDir` where configured `user` have rights to create a folder and tiddlywiki will create folder on startup.
