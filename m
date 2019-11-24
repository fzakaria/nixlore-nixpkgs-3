From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.nginx*: port to python
Date: Sun, 24 Nov 2019 22:02:34 +0000
Message-ID: <74072.rc349950330@nixpkgs.nixlore.dev>
In-Reply-To: <74072.patch.c5c7ccf02255@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev> <74072.patch.c5c7ccf02255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072#discussion_r349950330
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -69,43 +69,46 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> +        newEtag = checkEtag
> +        assert oldEtag != newEtag
> +
> +    with subtest("config is reloaded on nixos-rebuild switch"):
> +        webserver.succeed(
> +            "${justReloadSystem}/bin/switch-to-configuration test >&2"
> +        )
> +        webserver.wait_for_open_port("8080")

```suggestion
        webserver.wait_for_open_port(8080)
```
