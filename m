From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Sat, 27 Apr 2024 17:41:05 +0000
Message-ID: <67598.rc1581872004@nixpkgs.nixlore.dev>
In-Reply-To: <67598.patch.09f37c098c05@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev> <67598.patch.09f37c098c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#discussion_r1581872004
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -62,6 +62,15 @@ in
>          '';
>        };

I would update the option description here to mention this will by default resolve upstream DNS services and if that's not wanted, to set `useResolvConfUpstreams` to `false`.
