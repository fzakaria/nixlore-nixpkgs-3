From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Wed, 29 Jan 2020 21:30:51 +0000
Message-ID: <78648.rc372640640@nixpkgs.nixlore.dev>
In-Reply-To: <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev> <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#discussion_r372640640
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/environment-skel.nix b/nixos/tests/environment-skel.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "environment-skel";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ mkg20001 ];
> +  };
> +
> +  nodes = {
> +    machine = { config, lib, pkgs, ... }: {
> +      users.users.testuser = {

shouldn't copySkel be set?
