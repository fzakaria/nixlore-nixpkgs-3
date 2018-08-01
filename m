From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Wed, 01 Aug 2018 04:09:09 +0000
Message-ID: <44217.rc206750363@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206750363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    # Ensure that all plugins get their interpreter paths fixed up.
> +    find $out/lib -name \*.py -type f -print0 | while read -d "" f; do
> +      chmod a+x "$f"
> +    done
> +  '';
> +
> +  #doCheck = true;

Please add a comment why this is disabled.
