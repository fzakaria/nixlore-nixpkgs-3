From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.rabbitmq: port to python
Date: Mon, 25 Nov 2019 14:08:42 +0000
Message-ID: <74123.rc350203294@nixpkgs.nixlore.dev>
In-Reply-To: <74123.patch.248a3de9485e@nixpkgs.nixlore.dev>
References: <74123@nixpkgs.nixlore.dev> <74123.patch.248a3de9485e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74123#discussion_r350203294
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
> @@ -1,21 +1,21 @@
> [...]
> -    startAll;
> +    machine.start()
>  
> -    $one->waitForUnit("rabbitmq.service");
> -    $one->waitUntilSucceeds("su -s ${pkgs.stdenv.shell} rabbitmq -c \"rabbitmqctl status\"");
> +    machine.wait_for_unit("rabbitmq.service")
> +    machine.wait_until_succeeds(
> +        'su -s ${pkgs.stdenv.shell} rabbitmq -c "rabbitmqctl status"'

I'm wondering why this uses stdenv,shell, this really shouldn't be an issue.
It should probably be
```suggestion
        'su - rabbitmq -c "rabbitmqctl status"'
```
