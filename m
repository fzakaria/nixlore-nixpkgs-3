From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixups after new security wrapper
Date: Tue, 14 Feb 2017 22:29:44 +0000
Message-ID: <22806.rc101160171@nixpkgs.nixlore.dev>
In-Reply-To: <22806.patch.b1bfe9d3db71@nixpkgs.nixlore.dev>
References: <22806@nixpkgs.nixlore.dev> <22806.patch.b1bfe9d3db71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22806#discussion_r101160171
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -32,6 +32,9 @@ with lib;
>  
>      (mkRenamedOptionModule [ "services" "clamav" "updater" "config" ] [ "services" "clamav" "updater" "extraConfig" ])
>  
> +    (mkRemovedOptionModule [ "security" "setuidOwners" ] "Use security.wrappers instead")

Oh, I totally missed this, thanks!
