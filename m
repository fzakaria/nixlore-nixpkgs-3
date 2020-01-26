From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sun, 26 Jan 2020 15:23:26 +0000
Message-ID: <78556.rc371007258@nixpkgs.nixlore.dev>
In-Reply-To: <78556.r348385961@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.r348385961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r371007258
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/proxy.nix b/nixos/tests/proxy.nix
> @@ -1,97 +1,90 @@
> [...]
> +    proxy.wait_for_unit("httpd")
> +    backend1.wait_for_unit("httpd")
> +    backend2.wait_for_unit("httpd")
> +    client.wait_for_unit("network.target")
> 
> -      $client->succeed("curl --fail http://proxy/server-status");
> +    # With the back-ends up, the proxy should work.
> +    client.succeed("curl --fail http://proxy/")

This also fails for me.

```
client: must succeed: curl --fail http://proxy/
error: 'utf-8' codec can't decode byte 0xa9 in position 51: invalid start byte
cleaning up

```
