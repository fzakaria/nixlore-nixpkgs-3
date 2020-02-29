From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 04:13:14 +0000
Message-ID: <81327.rc385999252@nixpkgs.nixlore.dev>
In-Reply-To: <81327.rc385999228@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev> <81327.rc385999228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#discussion_r385999252
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
> @@ -0,0 +1,43 @@
> [...]
> +  enableOCR = true;
> +
> +  testScript = { nodes, ... }: let
> +    user = nodes.machine.config.users.users.alice;
> +  in ''
> +    with subtest("Wait for cage to boot up"):
> +        start_all()
> +        machine.wait_for_file("/run/user/1000/wayland-0.lock")

I have `uid` user-account.nix for this purpose.
