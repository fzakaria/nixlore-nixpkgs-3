From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Thu, 06 Jun 2019 07:31:34 +0000
Message-ID: <62753.rc291052490@nixpkgs.nixlore.dev>
In-Reply-To: <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291052490
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp $src $out/share/${pname}
> +    echo "#!${runtimeShell}" > $out/bin/${pname}
> +    echo "${appimage-run}/bin/appimage-run $out/share/${pname}" >> $out/bin/${pname}
> +    chmod +x $out/bin/${pname} $out/share/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Ledger Live (Desktop)";

The description shouldn't really be the name of the package. I found "The companion to your Ledger hardware wallet" on their website but that's more of a slogan so there is almost certainly something better.
