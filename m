From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: Fix CA files
Date: Sat, 15 Jun 2019 08:08:25 +0000
Message-ID: <63029.rc294039118@nixpkgs.nixlore.dev>
In-Reply-To: <63029.patch.e4c5dffd8d75@nixpkgs.nixlore.dev>
References: <63029@nixpkgs.nixlore.dev> <63029.patch.e4c5dffd8d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63029#discussion_r294039118
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -195,7 +195,7 @@ in
>                 connect = ${v.connect}
>                 verifyChain = ${yesNo v.verifyChain}
>                 verifyPeer = ${yesNo v.verifyPeer}
> -               ${optionalString (v.CAPath != null) "CApath = ${v.CAPath}"}
> +               ${optionalString (v.CAPath != null) "CAfile = ${v.CAPath}"}

I think there is nothing wrong with this option per se, but just the default value that gets substituted. Maybe it's sufficient to change `${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt` to `${pkgs.cacert}/etc/ssl/certs`?

Otherwise, we should consider changing the option `CAPath` to `CAfile` or add both, as [both variants are valid](https://www.stunnel.org/howto.html).
