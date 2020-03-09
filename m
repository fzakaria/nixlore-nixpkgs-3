From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Paperwork update
Date: Mon, 09 Mar 2020 21:35:13 +0000
Message-ID: <81969.rc389975027@nixpkgs.nixlore.dev>
In-Reply-To: <81969.rc389464763@nixpkgs.nixlore.dev>
References: <81969@nixpkgs.nixlore.dev> <81969.rc389464763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81969#discussion_r389975027
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
> @@ -46,9 +54,27 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    # paperwork-shell needs to be re-wrapped with access to paperwork
> +    cp ${python3Packages.paperwork-backend}/bin/.paperwork-shell-wrapped $out/bin/paperwork-shell
> +    # install desktop files and icons
> +    # paperwork-shell install copies everything to $HOME/.local/share instead of $out/share
> +    mkdir -p home/.local
> +    mkdir -p $out/share
> +    ln -s $out/share home/.local/share
> +    HOME=$(readlink -f home) $out/bin/paperwork-shell install

yes your suggestion works :)
(minus the typo)

about paperwork-shell: yes, for example `result/bin/paperwork-shell chkdeps paperwork` works whereas it used to complain about a missing paperwork module.
