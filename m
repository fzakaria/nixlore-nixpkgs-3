From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: assertion for too long interface names
Date: Thu, 09 Nov 2017 12:15:15 +0000
Message-ID: <30127.rc149945449@nixpkgs.nixlore.dev>
In-Reply-To: <30127.rc149908314@nixpkgs.nixlore.dev>
References: <30127@nixpkgs.nixlore.dev> <30127.rc149908314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30127#discussion_r149945449
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -924,6 +924,14 @@ in
> [...]
>          message = "The networking.interfaces.${i.name}.subnetMask option is defunct. Use prefixLength instead.";
> +      })) ++ (flip map interfaces (i: {
> +        # With the linux kernel, interface name length is limited by IFNAMSIZ
> +        # to 16 bytes, including the trailing null byte.
> +        # See include/linux/if.h in the kernel sources
> +        assertion = stringLength i.name < 16;
> +        message = ''
> +          The name of networking.interfaces."${i.name}" is too long, it needs to be less than 16 characters.

@4z3 The idea was to avoid misinterpretations when the interface name contains a dot.

e.g. the tinc nixos module names interfaces like `tinc.${networkname}`, which would result in the error message `The name of networking.interfaces.tinc.examplenet is too long, it needs to be less than 16 characters`. This would obscure that the limit is not broken by `${networkname}`, but by `tinc.${networkname}` (and also look like `tinc` is a submodule of `networking.interfaces`).

But yes, this is now inconsistent with the surrounding code, forgot about this. What do you think?
