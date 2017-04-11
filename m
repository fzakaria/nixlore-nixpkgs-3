From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-nm: Fix cipher discovery by setting path to openvpn
Date: Tue, 11 Apr 2017 07:36:28 +0000
Message-ID: <24816.rc110832229@nixpkgs.nixlore.dev>
In-Reply-To: <24816.patch.7c75940c5e63@nixpkgs.nixlore.dev>
References: <24816@nixpkgs.nixlore.dev> <24816.patch.7c75940c5e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24816#discussion_r110832229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-nm/default.nix b/pkgs/desktops/plasma-5/plasma-nm/default.nix
> @@ -14,6 +14,10 @@ plasmaPackage {
>        src = ./0001-mobile-broadband-provider-info-path.patch;
>        inherit mobile_broadband_provider_info;
>      })
> +    (substituteAll {
> +      src = ./0002-openvpn-binary-path.patch;
> +      inherit openvpn;
> +    })

I would prefer `makeWrapper` to extend PATH if possible, so we do not have to maintain this patch in future updates.
