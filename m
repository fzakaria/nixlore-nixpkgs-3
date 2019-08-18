From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:13:03 +0000
Message-ID: <57429.rc315002576@nixpkgs.nixlore.dev>
In-Reply-To: <57429.patch.5f86231d7673@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.patch.5f86231d7673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r315002576
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -32,12 +32,26 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>            echo hello world > "$out/index.html"
>          '';
>        };
> +
> +      services.nginx.enableReload = true;
> +
> +      nesting.clone = [
> +          {

Nitpick: Indentation.
