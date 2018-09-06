From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullidentdmod: Init
Date: Thu, 06 Sep 2018 14:22:36 +0000
Message-ID: <46144.rc215644828@nixpkgs.nixlore.dev>
In-Reply-To: <46144.patch.32a2d08b232f@nixpkgs.nixlore.dev>
References: <46144@nixpkgs.nixlore.dev> <46144.patch.32a2d08b232f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46144#discussion_r215644828
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nullidentdmod.nix b/nixos/modules/services/networking/nullidentdmod.nix
> @@ -0,0 +1,36 @@
> [...]
> +      socketConfig.Accept = true;
> +      wantedBy = [ "sockets.target" ];
> +    };
> +
> +    systemd.services."nullidentdmod@" = {
> +      description = "NullidentdMod service";
> +      serviceConfig = {
> +        User = "nobody";

Use `DynamicUser=true` instead of nobody. ~~Are you sue that `nullidentdmod.sockets` starts `nullidentdmod@` and not `nullidentdmod`?~~
