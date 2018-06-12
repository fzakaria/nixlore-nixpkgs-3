From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Tue, 12 Jun 2018 12:17:53 +0000
Message-ID: <41858.rc194715057@nixpkgs.nixlore.dev>
In-Reply-To: <41858.rc194552146@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev> <41858.rc194552146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#discussion_r194715057
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initial-home-contents.nix b/nixos/tests/initial-home-contents.nix
> @@ -0,0 +1,27 @@
> [...]
> +    maintainers = [ bobvanderlinden ];
> +  };
> +
> +  nodes = {
> +    machine = { config, lib, pkgs, ... }: {
> +      users.users.testuser = {
> +        isNormalUser = true;
> +        home = "/home/testuser";

`isNormalUser` implies `createHome` as well: https://github.com/bobvanderlinden/nixpkgs/blob/e406c2d95d497da3ca6d05ac0c0a84188d372bed/nixos/modules/config/users-groups.nix#L280-L286
