From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Fri, 22 Dec 2017 02:28:35 +0000
Message-ID: <32960.rc158419418@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc158411350@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc158411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r158419418
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -91,36 +118,112 @@ let
> [...]
>      };
>  
> -    console = mkOption {
> +    register = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Allow users to register on this server using a client and change passwords";
> +    };

Ah, actually, this has not much to do with the 0.10 update in itself, I just stumbled over it during cleaning and creating the new module section. 😅

Previously, enabling this module was not exposed, but tied to the state of `services.prosody.allowRegistration`. The author probably thought that the module has no benefit when registration is disabled (it has, users can change their passwords themselves) or that enabling it would allow users to register even if `services.prosody.allowRegistration = false;` (it doesn't, this module is actually what gets configured through `services.prosody.allowRegistration`).

`services.prosody.allowRegistration = false;` and `services.prosody.modules.register = true;` is also upstream's default.

For server admins upgrading, the only effect should be that users can change their passwords via their XMPP clients now, even when public registration via XMPP is disabled, i.e. users are managed manually with the `prosodyctl` command line tool.
