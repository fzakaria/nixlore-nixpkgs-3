From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mautrix: unify bridge modules
Date: Sun, 13 Dec 2026 23:13:57 +0000
Message-ID: <581772.rc4906782697@nixpkgs.nixlore.dev>
In-Reply-To: <581772.rc4898536294@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.rc4898536294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4906782697
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213231357.eZGlUqwZJv9JcmHXgTPTRywlgvOAXjkQBMZHfhgeDtU@z>

> diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
> @@ -0,0 +1,64 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  common = import ./common.nix { inherit lib pkgs; };
> +in
> +common.mkBridge {

>  For example (available in mautrix.md):

Can't we use this structure by default already then?
Like, I think the *arr approach is actually better because it doesn't have a global helper function with no hint how to add custom stuff.
