From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Remove non-working socket activation
Date: Fri, 28 Sep 2018 06:30:37 +0000
Message-ID: <47449.rc221152489@nixpkgs.nixlore.dev>
In-Reply-To: <47449.patch.783a58f363fd@nixpkgs.nixlore.dev>
References: <47449@nixpkgs.nixlore.dev> <47449.patch.783a58f363fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47449#discussion_r221152489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -299,41 +247,21 @@ in
> [...]
> -            SocketGroup = mkIf (isUnixSocket each.value.socket) each.value.group;
> -            SocketMode = mkIf (isUnixSocket each.value.socket) each.value.mode;
> -          };
> -        };
> -      }) allMappedSockets));
>    };
>    imports = [
>      (mkRenamedOptionModule [ "services" "rspamd" "bindSocket" ] [ "services" "rspamd" "workers" "normal" "bindSockets" ])

Please also add it as `mkRemovedOptionModule` here.
