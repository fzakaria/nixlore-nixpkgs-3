From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: automatically setup privilege delegation
Date: Mon, 09 Mar 2020 10:03:55 +0000
Message-ID: <79759.rc389562210@nixpkgs.nixlore.dev>
In-Reply-To: <79759.patch.733acfa140d5@nixpkgs.nixlore.dev>
References: <79759@nixpkgs.nixlore.dev> <79759.patch.733acfa140d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79759#discussion_r389562210
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
> @@ -69,11 +69,11 @@ in {
> [...]
>      )
>  
> -    source.succeed("mkdir -m 700 /root/.ssh")
>      source.succeed(
> -        "cat '${snakeOilPrivateKey}' > /root/.ssh/id_ecdsa"
> +        "cat '${snakeOilPrivateKey}' > /tmp/id_ecdsa",
> +        "chmod 600 /tmp/id_ecdsa",
> +        "chown syncoid:syncoid /tmp/id_ecdsa",

```suggestion
        "mkdir -m 700 -p /var/lib/syncoid",
        "cat '${snakeOilPrivateKey}' > /var/lib/syncoid/id_ecdsa",
        "chmod 600 /var/lib/syncoid/id_ecdsa",
        "chown -R syncoid:syncoid /var/lib/syncoid/",
```
