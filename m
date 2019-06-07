From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Fri, 07 Jun 2019 06:13:08 +0000
Message-ID: <62753.rc291463249@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291052490@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291052490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291463249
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



meta.description should:

    Be capitalized.
    Not start with the package name.
    Not have a period at the end.

This is what contributing.md says and it doesn't seem like a helpful description, even if it is the description on their github
