From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Fri, 09 Feb 2018 11:38:36 +0000
Message-ID: <34562.rc167205923@nixpkgs.nixlore.dev>
In-Reply-To: <34562.rc167205447@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev> <34562.rc167205447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#discussion_r167205923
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

Thinking about this more you probably also want to write a brief changelog entry about "breaking" changes in regards to rspamd ;-)
