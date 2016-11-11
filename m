From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Fri, 11 Nov 2016 02:39:15 +0000
Message-ID: <20303.rc87528719@nixpkgs.nixlore.dev>
In-Reply-To: <20303.rc87361625@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev> <20303.rc87361625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#discussion_r87528719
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

Thinking about it more, you're right; I misunderstood how systemd sockets work.
