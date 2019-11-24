From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.nginx*: port to python
Date: Sun, 24 Nov 2019 21:57:53 +0000
Message-ID: <74072.rc349949993@nixpkgs.nixlore.dev>
In-Reply-To: <74072.patch.c5c7ccf02255@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev> <74072.patch.c5c7ccf02255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072#discussion_r349949993
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -69,43 +69,46 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> -    };
> 
> -    subtest "restart when nginx package changes", sub {
> -      $webserver->succeed("${reloadRestartSystem}/bin/switch-to-configuration test >&2");
> -      $webserver->waitForUnit("nginx");
> -      $webserver->succeed("journalctl -u nginx | grep -q -i stopped");
> -    };
> +    def checkEtag():

```suggestion
    def check_etag():
```
