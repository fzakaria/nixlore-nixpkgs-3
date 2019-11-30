From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Paperwork update
Date: Sat, 30 Nov 2019 23:39:54 +0000
Message-ID: <74732.rc352310316@nixpkgs.nixlore.dev>
In-Reply-To: <74732.patch.5f44322c117a@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev> <74732.patch.5f44322c117a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732#discussion_r352310316
X-GitHub-Login: aszlig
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

Hm, can't this be directly patched instead?
