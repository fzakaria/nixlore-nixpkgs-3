From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Paperwork update
Date: Sun, 01 Dec 2019 11:48:42 +0000
Message-ID: <74732.rc352338766@nixpkgs.nixlore.dev>
In-Reply-To: <74732.rc352310316@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev> <74732.rc352310316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732#discussion_r352338766
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
> @@ -46,9 +54,27 @@ python3Packages.buildPythonApplication rec {
> [...]
>    }}/lib/aspell";
>  
> +  postInstall = ''
> +    # paperwork-shell needs to be re-wrapped with access to paperwork
> +    cp ${python3Packages.paperwork-backend}/bin/.paperwork-shell-wrapped $out/bin/paperwork-shell
> +    # install desktop files and icons
> +    # paperwork-shell install copies everything to $HOME/.local/share instead of $out/share
> +    mkdir -p home/.local

Patching is not better, because the user is supposed to be able to call paperwork-shell install.
