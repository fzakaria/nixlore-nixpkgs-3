From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos vdr: introduce option enableLirc
Date: Fri, 04 Jan 2019 07:58:54 +0000
Message-ID: <52943.rc245230825@nixpkgs.nixlore.dev>
In-Reply-To: <52943.patch.9b2f0fbcdd4c@nixpkgs.nixlore.dev>
References: <52943@nixpkgs.nixlore.dev> <52943.patch.9b2f0fbcdd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52943#discussion_r245230825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -49,8 +56,7 @@ in {
>        description = "LIRC daemon socket";
>        wantedBy = [ "sockets.target" ];
>        socketConfig = {
> -        # default search path
> -        ListenStream = "/run/lirc/lircd";
> +        ListenStream = cfg.socket;

Unless we really need this option, I would rather hard-code it.
