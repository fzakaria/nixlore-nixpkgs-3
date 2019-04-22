From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Mon, 22 Apr 2019 19:24:47 +0000
Message-ID: <60019.rc277404154@nixpkgs.nixlore.dev>
In-Reply-To: <60019.rc277360197@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev> <60019.rc277360197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277404154
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nzbget.nix b/nixos/tests/nzbget.nix
> @@ -0,0 +1,22 @@
> [...]
> +  name = "nzbget";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ aanderse flokli ];
> +  };
> +
> +  nodes = {
> +    server = { ... }: {
> +      services.nzbget.enable = true;

Booooh!
