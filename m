From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/magic-wormhole-mailbox-server: init
Date: Mon, 30 Mar 2020 14:18:20 +0000
Message-ID: <83768.rc400228249@nixpkgs.nixlore.dev>
In-Reply-To: <83768.rc400131147@nixpkgs.nixlore.dev>
References: <83768@nixpkgs.nixlore.dev> <83768.rc400131147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83768#discussion_r400228249
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/magic-wormhole-mailbox-server.nix b/nixos/tests/magic-wormhole-mailbox-server.nix
> @@ -0,0 +1,18 @@
> [...]
> +      services.magic-wormhole-mailbox-server.enable = true;
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("magic-wormhole-mailbox-server.service")
> +    machine.wait_for_open_port(4000)

@tfc great suggestion.
