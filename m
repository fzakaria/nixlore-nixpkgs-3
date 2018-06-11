From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Mon, 11 Jun 2018 21:21:58 +0000
Message-ID: <41858.rc194552146@nixpkgs.nixlore.dev>
In-Reply-To: <41858.patch.e406c2d95d49@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev> <41858.patch.e406c2d95d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#discussion_r194552146
X-GitHub-Login: tenten8401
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

Should this have `createHome` set to `true` here?

Asking because of: https://github.com/bobvanderlinden/nixpkgs/blob/7488d5be2256473f65e78e978362bac31bbb7858/nixos/modules/config/update-users-groups.pl#L215

I could be wrong.
