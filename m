From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sun, 26 Jan 2020 15:58:25 +0000
Message-ID: <78556.rc371009966@nixpkgs.nixlore.dev>
In-Reply-To: <78556.rc371007258@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.rc371007258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r371009966
X-GitHub-Login: tfc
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

oh this works for my machine because in #78555 i drop utf8 symbols. interestingly, this overlaps with #75462 which doesnt seem to fail on that thing
