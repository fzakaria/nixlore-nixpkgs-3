From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Fri, 11 Nov 2016 01:20:45 +0000
Message-ID: <20303.rc87522000@nixpkgs.nixlore.dev>
In-Reply-To: <20303.rc87361625@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev> <20303.rc87361625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#discussion_r87522000
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
> @@ -277,7 +277,8 @@ in
>          ExecStart = "${dnscrypt-proxy}/bin/dnscrypt-proxy ${toString daemonArgs}";
>          Restart = "always";
>          User = "dnscrypt-proxy";
> -
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";

It absolutely is redundant :)

From what I understand, AC adds CAP_NET_BIND to the capabilities of a process (by inheriting them), and CBS restricts the possible capabilities to be solely CAP_NET_BIND; it is merely an extra safeguard in case systemd screws up.
