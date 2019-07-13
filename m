From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sat, 13 Jul 2019 13:42:44 +0000
Message-ID: <60436.rc303205956@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302782057@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302782057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303205956
X-GitHub-Login: aanderse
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

I'm unsure as to why `tmpfiles` would fail under this scenario. I added the following to my `configuration.nix`:
```
  systemd.tmpfiles.rules = [
    "d '/home/aaron/wiki/path' 0750 aaron users - -"
  ];
```
The directory is created, as expected:
```
~> ls -altr /home/aaron/wiki
total 34
drwxr-x---  2 aaron users   2 Jul 13 09:39 path
drwx------ 60 aaron users 127 Jul 13 09:39 ..
drwxr-xr-x  3 root  root    3 Jul 13 09:39 .
```
Can you please elaborate a bit on the directory creation with `tmpfiles` problem?
