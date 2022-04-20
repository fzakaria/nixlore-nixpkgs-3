From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Wed, 20 Apr 2022 17:35:55 +0000
Message-ID: <82609.rc854391740@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r854391740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +    substituteInPlace scripts/build-styles.sh \
> +      --replace '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
> +      --replace '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
> +
> +    substituteInPlace pylib/common.py --replace "/usr/share/polychromatic" "$out/share/polychromatic"
> +
> +    scripts/build-styles.sh

That should be done in pre- or postConfigure or preBuild.
