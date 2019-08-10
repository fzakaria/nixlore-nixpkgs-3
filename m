From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Sat, 10 Aug 2019 08:59:41 +0000
Message-ID: <49716.rc312696456@nixpkgs.nixlore.dev>
In-Reply-To: <49716.patch.d41e868e02b1@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev> <49716.patch.d41e868e02b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#discussion_r312696456
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchurl, unzip, atomEnv, makeDesktopItem,
> -  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret }:
> +  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,
> +  isInsiders ? false }:

How does one actually set this? I was hoping there would be `vscode` and `vscode-insiders` packages, but no suck luck.
