From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Thu, 10 Nov 2016 10:00:02 +0000
Message-ID: <20303.rc87361625@nixpkgs.nixlore.dev>
In-Reply-To: <20303.patch.5b465e31dae2@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev> <20303.patch.5b465e31dae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#discussion_r87361625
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

This seems redundant, given that we're already running as an unprivileged user. Adding to the ambient would suffice. However, the socket is setup by systemd and passed along to the daemon so it doesn't actually need it anyway. Please remove this or add a comment as to what it accomplishes.
