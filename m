From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-nm: Fix cipher discovery by setting path to openvpn
Date: Tue, 11 Apr 2017 07:37:40 +0000
Message-ID: <24816.rc110832425@nixpkgs.nixlore.dev>
In-Reply-To: <24816.rc110832229@nixpkgs.nixlore.dev>
References: <24816@nixpkgs.nixlore.dev> <24816.rc110832229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24816#discussion_r110832425
X-GitHub-Login: benley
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

That does sound sensible; I only went with a patch following the existing example.  I'll switch to a wrapper.
