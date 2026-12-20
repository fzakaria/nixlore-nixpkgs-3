From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sun, 20 Dec 2026 11:46:58 +0000
Message-ID: <604805.rc4992789212@nixpkgs.nixlore.dev>
In-Reply-To: <604805.rc4990044967@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev> <604805.rc4990044967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805#discussion_r4992789212
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I think substituteInPlace is fine. One of the benefits I see with patches is that we are _guaranteed_ to get build time failure when they no longer apply, but here we have substituteInPlace --replace-fail, so we're good.
