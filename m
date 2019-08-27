From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Tue, 27 Aug 2019 07:45:26 +0000
Message-ID: <67522.rc317937304@nixpkgs.nixlore.dev>
In-Reply-To: <67522.rc317932078@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.rc317932078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r317937304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -257,20 +259,27 @@ in
>        fonts.fonts = with pkgs; [
>          cantarell-fonts
>          dejavu_fonts
> +        noto-fonts-emoji

After doing some research, it seems when Ubuntu made this change users had the same issue.
If we can't resolve the issue `emojiFont` option would be acceptable, as I don't want to break existing configs introducing the conflict.
