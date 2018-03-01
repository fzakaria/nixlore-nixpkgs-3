From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3: switch to updateScript
Date: Thu, 01 Mar 2018 02:15:20 +0000
Message-ID: <33086.rc171446834@nixpkgs.nixlore.dev>
In-Reply-To: <33086.patch.546e7669b211@nixpkgs.nixlore.dev>
References: <33086@nixpkgs.nixlore.dev> <33086.patch.546e7669b211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33086#discussion_r171446834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/evolution/default.nix b/pkgs/desktops/gnome-3/apps/evolution/default.nix
> @@ -7,7 +7,17 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/evolution/${gnome3.versionBranch version}/${name}.tar.xz";
> +    sha256 = "091621f21827e2dfb8057f3b2c3a215c4e97a692c59d0a4ee33108af571de60e";
> +  };
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript { packageName = "evolution"; attrPath = "gnome3.evolution"; };

I do not like the need to specify the `attrPath` here very much but `update-source-version` cannot do without it.
