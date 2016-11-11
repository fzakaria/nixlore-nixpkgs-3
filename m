From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Fri, 11 Nov 2016 01:37:38 +0000
Message-ID: <20303.rc87523668@nixpkgs.nixlore.dev>
In-Reply-To: <20303.rc87361625@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev> <20303.rc87361625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#discussion_r87523668
X-GitHub-Login: joachifm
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

But AmbientCapabilities _grants_ the capability to an unprivileged process; with this patch, the service runs with more caps than before.

For this to be worth it we'd have to expect that systemd would somehow decide to run the daemon as root and still respect the caps. That sounds like a serious bug in systemd to me and I think it's inappropriate to attempt to account for it. I mean, if we start trying to anticipate odd bugs like that, we're entering a fairly deep rabbit hole ...
