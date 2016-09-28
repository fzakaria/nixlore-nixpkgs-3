From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:31:30 +0000
Message-ID: <17670.rc80865964@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.e896c1471ddf@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.e896c1471ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80865964
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
> @@ -109,13 +109,15 @@ in {
>        after = [ "network.target" ];
>        preStart = ''
>          mkdir -p /var/spool/smtpd
> +        chmod 711 /var/spool/smtpd

These changes don't seem to belong to this PR
