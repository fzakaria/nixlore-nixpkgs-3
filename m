From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nix-ssh-serve: port to python
Date: Mon, 25 Nov 2019 20:22:30 +0000
Message-ID: <73994.rc350400952@nixpkgs.nixlore.dev>
In-Reply-To: <73994.rc349914894@nixpkgs.nixlore.dev>
References: <73994@nixpkgs.nixlore.dev> <73994.rc349914894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73994#discussion_r350400952
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-ssh-serve.nix b/nixos/tests/nix-ssh-serve.nix
> @@ -18,22 +18,28 @@ in
> [...]
> +       client.succeed("mkdir -m 700 /root/.ssh")
> +       client.succeed(
> +           "cat ${ssh-config} > /root/.ssh/config"
> +       )
> +       client.succeed(
> +           "cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa"
> +       )
> +       client.succeed("chmod 600 /root/.ssh/id_ecdsa")

There'll be https://github.com/NixOS/nixpkgs/issues/22401 soon to copy things generated in the VM to `$out`, but I don't think we can solve this one here much better currently.

We could indirect via a file in the nix store, and cp the store path, because it's also in the VM.
