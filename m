From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt: Auto-restart
Date: Thu, 10 Nov 2016 10:20:34 +0000
Message-ID: <20303.rc87365299@nixpkgs.nixlore.dev>
In-Reply-To: <20303.patch.5b465e31dae2@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev> <20303.patch.5b465e31dae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303#discussion_r87365299
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
> @@ -263,7 +263,7 @@ in
>      systemd.services.dnscrypt-proxy = {
>        description = "dnscrypt-proxy daemon";
>  
> -      after = [ "network.target" ]
> +      after = [ "network-online.target" ]

I believe the daemon can do useful work before network-online comes up (generate keys and whatnot) and it will retry the handshake forever, in my experience, so it doesn't matter that it can't do it immediately upon startup. Thus I think plain network.target is more appropriate (it is what upstream uses).
