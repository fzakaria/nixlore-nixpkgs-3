From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Tue, 22 Dec 2026 15:28:21 +0000
Message-ID: <596832.rc5019546117@nixpkgs.nixlore.dev>
In-Reply-To: <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5019546117
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222152821._D2dibulBYiNAr2D5g7nXfc6mgpn-vYQeK_bCD1jkJM@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -288,6 +329,8 @@ in
>      systemd.services.monero = {
>        description = "monero daemon";
>        after = [ "network.target" ];
> +      wants = [ "network.target" ];

> Note that network.target is a passive unit: you cannot start it directly and it is not pulled in by any services that want to make use of the network. Instead, it is pulled in by the network management services themselves. Services using the network should hence simply place an After=network.target stanza in their unit files, without Wants=network.target or Requires=network.target.

https://systemd.io/NETWORK_ONLINE/
