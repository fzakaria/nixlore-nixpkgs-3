From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port NixOs tests to python
Date: Sun, 15 Dec 2019 15:40:43 +0000
Message-ID: <75695.rc357986956@nixpkgs.nixlore.dev>
In-Reply-To: <75695.patch.1f2030fdcb2a@nixpkgs.nixlore.dev>
References: <75695@nixpkgs.nixlore.dev> <75695.patch.1f2030fdcb2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75695#discussion_r357986956
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mailcatcher.nix b/nixos/tests/mailcatcher.nix
> @@ -16,11 +16,15 @@ import ./make-test.nix ({ lib, ... }:
> [...]
> -    $machine->succeed('curl http://localhost:1080/messages/1.source') =~ /this is the body of the email/ or die;
> +    machine.wait_for_unit("mailcatcher.service")
> +    machine.wait_for_open_port("1025")
> +    machine.succeed(
> +        'echo "this is the body of the email" | mail -s "subject" root@example.org'
> +    )
> +    machine.succeed(
> +        'curl http://localhost:1080/messages/1.source | grep "this is the body of the email"'

this would also look more elegant with a python assert.
