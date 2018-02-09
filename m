From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Fri, 09 Feb 2018 11:35:55 +0000
Message-ID: <34562.rc167205447@nixpkgs.nixlore.dev>
In-Reply-To: <34562.patch.908fc5e14b59@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev> <34562.patch.908fc5e14b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#discussion_r167205447
X-GitHub-Login: andir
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

Should we add some deprecation deadlin from the beginning? Like saying "with 18.09 this will be removed!" ?
