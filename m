From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.rxe: port to python
Date: Wed, 20 Nov 2019 18:22:25 +0000
Message-ID: <73568.rc348670651@nixpkgs.nixlore.dev>
In-Reply-To: <73568.patch.f2564a40087b@nixpkgs.nixlore.dev>
References: <73568@nixpkgs.nixlore.dev> <73568.patch.f2564a40087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73568#discussion_r348670651
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rxe.nix b/nixos/tests/rxe.nix
> @@ -26,27 +26,27 @@ in {
> [...]
> -    $client->succeed("sleep 2; ibv_ud_pingpong -p 4800 -s 1024 -g0 server");
> +    server.succeed("screen -dmS ud_pingpong ibv_ud_pingpong -p 4800 -s 1024 -g0")
> +    client.succeed("sleep 2; ibv_ud_pingpong -p 4800 -s 1024 -g0 server")
>  
> -    $server->succeed("screen -dmS srq_pingpong ibv_srq_pingpong -p 4800 -g0");
> -    $client->succeed("sleep 2; ibv_srq_pingpong -p 4800 -g0 server");
> +    server.succeed("screen -dmS srq_pingpong ibv_srq_pingpong -p 4800 -g0")
> +    client.succeed("sleep 2; ibv_srq_pingpong -p 4800 -g0 server")

This looks like it could be:

```python
for str in "rc", "uc", "ud", "srq":
    server.succeed("screen -dmS {}_pingpong ibv_{}_pingpong -p 4800 -g0".format(src, src))
    client.succeed("sleep 2; ibv_{}_pingpong -p 4800 -s 1024 -g0 server".format(src))
```
