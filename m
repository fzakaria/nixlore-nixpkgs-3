From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Fri, 09 Feb 2018 13:04:26 +0000
Message-ID: <34562.rc167221777@nixpkgs.nixlore.dev>
In-Reply-To: <34562.rc167205447@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev> <34562.rc167205447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#discussion_r167221777
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -128,23 +294,48 @@ in
> [...]
> +            SocketGroup = mkIf (isUnixSocket each.value.socket) each.value.group;
> +            SocketMode = mkIf (isUnixSocket each.value.socket) each.value.mode;
> +          };
> +        };
> +      }) allMappedSockets));
>    };
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "rspamd" "bindSocket" ] [ "services" "rspamd" "workers" "normal" "bindSockets" ])

Well since this does a rename and is backwards compatible it isn't really a breaking change. It works exactly like before when using the old options it just gives you a warning as well.

I also wouldn't add a deadline for removal since having the old option supported has at the moment no downsides and no other usage of `mkRenamedOptionModule` has such a deadline.
