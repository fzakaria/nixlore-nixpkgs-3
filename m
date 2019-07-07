From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 00:48:41 +0000
Message-ID: <60436.rc300846113@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r300846113
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,80 @@
> [...]
> +          ExecStart = "${exe} ${cfg.wikipath} --listen ${listenParams}";
> +        };
> +      };
> +    };
> +    users.users = mkIf (cfg.user == "tiddlywiki") {
> +      tiddlywiki = {
> +        home = "${cfg.wikipath}";
> +        createHome = true;

The recent convention in NixOS is to use `tmpfiles.d` instead of `createHome` in this type of situation, like so:
```
systemd.tmpfiles.rules = [
  "d '${cfg.wikipath}` - ${cfg.user} ${cfg.group} - -" ]
];
```
