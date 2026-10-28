From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 28 Oct 2026 23:25:54 +0000
Message-ID: <579760.rc4407145832@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.2802c054336a@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.2802c054336a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4407145832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028232554.fIDReOzzG4QFtk56eMbcQOO6zb-UBAY99Gfnm7NT2IU@z>

> diff --git a/nixos/modules/system/service/systemd/identity.nix b/nixos/modules/system/service/systemd/identity.nix
> @@ -0,0 +1,231 @@
> [...]
> +        # exactly that one definition, so other modules cannot override it.
> +        # Like nixops4's resource paths (`absoluteMemberPath`), the path is a
> +        # list of attribute names, to avoid dash ambiguity.
> +        absoluteServicePath = mkOption {
> +          type = types.listOf types.str;
> +          internal = true;
> +          readOnly = true;
> +        };

This one is not systemd-specific at all, nor is it (user) identity specific.
I expect it to be generally useful for all features that make references to other services, so I think we should just have this in the portable core, e.g. in `lib/services/service.nix`, or better yet, basically all of it in a new file in that dir.
That way it should also become a bit easier to see the mechanism, with how it propagates through the submodules.
