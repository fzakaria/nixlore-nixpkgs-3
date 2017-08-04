From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: add per-peer routing table option
Date: Fri, 04 Aug 2017 17:21:10 +0000
Message-ID: <27939.rc131441400@nixpkgs.nixlore.dev>
In-Reply-To: <27939.patch.eaab02b94f72@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev> <27939.patch.eaab02b94f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939#discussion_r131441400
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -240,7 +250,8 @@ in
>              peers = [
>                { allowedIPs = [ "192.168.20.1/32" ];
>                  publicKey  = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
> -                endpoint   = "demo.wireguard.io:12913"; }
> +                endpoint   = "demo.wireguard.io:12913";
> +                table      = "42"; }

Since most people will want to use the main table, I'd recommend keeping this out of the example.
