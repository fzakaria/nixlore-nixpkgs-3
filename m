From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 14:44:17 +0000
Message-ID: <64384.rc300833337@nixpkgs.nixlore.dev>
In-Reply-To: <64384.patch.19b714c4ef4a@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev> <64384.patch.19b714c4ef4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#discussion_r300833337
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -44,15 +44,39 @@ in
>        wantedBy = [ "multi-user.target" ];
>        preStart = ''
>          mkdir -p /var/lib/zerotier-one/networks.d
> -        chmod 700 /var/lib/zerotier-one
> -        chown -R root:root /var/lib/zerotier-one

Will this break existing installations?
