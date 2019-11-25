From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.containers*: port to python
Date: Mon, 25 Nov 2019 21:14:31 +0000
Message-ID: <74196.rc350425622@nixpkgs.nixlore.dev>
In-Reply-To: <74196.patch.da39d2be5a9b@nixpkgs.nixlore.dev>
References: <74196@nixpkgs.nixlore.dev> <74196.patch.da39d2be5a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74196#discussion_r350425622
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-reloadable.nix b/nixos/tests/containers-reloadable.nix
> @@ -48,18 +48,25 @@ in {
> [...]
>    in ''
> -    $client->start();
> -    $client->waitForUnit("default.target");
> -    $client->succeed("[[ \$(nixos-container run test1 cat /etc/check) == client_base ]] >&2");
> +    client.start()
> +    client.wait_for_unit("default.target")
> +
> +    client.succeed("[[ $(nixos-container run test1 cat /etc/check) == client_base ]] >&2")

```suggestion
    assert "client_base" in client.succeed("nixos-container run test1 cat /etc/check")
```
