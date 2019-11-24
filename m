From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.prosody*: port to python
Date: Sun, 24 Nov 2019 12:32:17 +0000
Message-ID: <74031.rc349920982@nixpkgs.nixlore.dev>
In-Reply-To: <74031.patch.433972d65b61@nixpkgs.nixlore.dev>
References: <74031@nixpkgs.nixlore.dev> <74031.patch.433972d65b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74031#discussion_r349920982
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/prosody.nix b/nixos/tests/xmpp/prosody.nix
> @@ -28,19 +28,19 @@ import ../make-test.nix {
>    };
>  
>    testScript = { nodes, ... }: ''
> -    $server->waitForUnit('prosody.service');
> -    $server->succeed('prosodyctl status') =~ /Prosody is running/;
> +    server.wait_for_unit("prosody.service")
> +    server.succeed('prosodyctl status | grep "Prosody is running"')

could we do something like `'Prosody is running' in server.succeed('prosodyctl status')`
