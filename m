From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/magic-wormhole-mailbox-server: init
Date: Mon, 30 Mar 2020 11:52:15 +0000
Message-ID: <83768.rc400131147@nixpkgs.nixlore.dev>
In-Reply-To: <83768.patch.af75bb17b984@nixpkgs.nixlore.dev>
References: <83768@nixpkgs.nixlore.dev> <83768.patch.af75bb17b984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83768#discussion_r400131147
X-GitHub-Login: tfc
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

i would find it pretty cool if this test also tested if the service works with clients. That might make this integration test become a pretty cool demo for how nixos integration tests work, actually.
