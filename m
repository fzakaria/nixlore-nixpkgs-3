From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:34:35 +0000
Message-ID: <604805.rc4990044967@nixpkgs.nixlore.dev>
In-Reply-To: <604805.patch.6446fb492446@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev> <604805.patch.6446fb492446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805#discussion_r4990044967
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213435.8HFSCWOebcLpMxn9VtK6btiQ5jZYcX33UARDU7aP45Y@z>

> diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
> @@ -81,12 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postInstall = ''
> -    if ! grep -q StartupWMClass= "$out/share/applications/virt-manager.desktop"; then
> -        echo "StartupWMClass=.virt-manager-wrapped" >> "$out/share/applications/virt-manager.desktop"
> -    else
> -        echo "error: upstream desktop file already contains StartupWMClass=, please update Nix expr" >&2
> -        exit 1

Would you please turn it into a patchfile?Additionally, is this an error upstream too? have you considered telling this to the repository maintainers of `virt-manager` ad issue ore pull request?
