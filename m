From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Cross compilation fixes [april 2020]
Date: Mon, 06 Apr 2020 15:24:30 +0000
Message-ID: <84415.rc404179235@nixpkgs.nixlore.dev>
In-Reply-To: <84415.patch.8a5059e1cc71@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev> <84415.patch.8a5059e1cc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415#discussion_r404179235
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -60,11 +60,13 @@ let
>        <fontconfig>
> 
>          ${concatStringsSep "\n" (map (font: "<dir>${font}</dir>") config.fonts.fonts)}
> +        ${optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''

Also please add a comment here.
