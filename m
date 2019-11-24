From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.nginx*: port to python
Date: Sun, 24 Nov 2019 23:47:52 +0000
Message-ID: <74072.rc349957155@nixpkgs.nixlore.dev>
In-Reply-To: <74072.rc349950284@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev> <74072.rc349950284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072#discussion_r349957155
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -69,43 +69,46 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> +    webserver.wait_for_open_port("80")
> +
> +    with subtest("check ETag if serving Nix store paths"):
> +        oldEtag = checkEtag
> +        webserver.succeed(
> +            "${etagSystem}/bin/switch-to-configuration test >&2"
> +        )
> +        webserver.sleep(1)  # race condition

I've taken this out for now, as I can't reproduce the failure even on a build machine running over load.
