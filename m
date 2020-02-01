From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/openarena: run real openarena clients
Date: Sat, 01 Feb 2020 18:09:35 +0000
Message-ID: <79016.rc373793536@nixpkgs.nixlore.dev>
In-Reply-To: <79016.patch.9f1c76f514a6@nixpkgs.nixlore.dev>
References: <79016@nixpkgs.nixlore.dev> <79016.patch.9f1c76f514a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79016#discussion_r373793536
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openarena.nix b/nixos/tests/openarena.nix
> @@ -1,41 +1,71 @@
> [...]
>  
> -      # The log line containing 'resolve address' is last and only message that occurs after
> -      # the server starts accepting clients.
> -      machine.wait_until_succeeds(
> -          "journalctl -u openarena.service | grep 'resolve address: dpmaster.deathmask.net'"
> -      )
> +      server.wait_for_unit("openarena")
> +      server.wait_until_succeeds("ss --numeric --udp --listening | grep -q 27960")

Isn't there a `wait_for_open_port()`?
