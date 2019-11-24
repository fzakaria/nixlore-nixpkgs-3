From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nix-ssh-serve: port to python
Date: Sun, 24 Nov 2019 10:29:19 +0000
Message-ID: <73994.rc349914894@nixpkgs.nixlore.dev>
In-Reply-To: <73994.patch.ba7734440081@nixpkgs.nixlore.dev>
References: <73994@nixpkgs.nixlore.dev> <73994.patch.ba7734440081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73994#discussion_r349914894
X-GitHub-Login: worldofpeace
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

Is there no way to do simple file operations on the node in the test driver with just python?
