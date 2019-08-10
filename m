From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Sat, 10 Aug 2019 11:48:58 +0000
Message-ID: <49716.rc312700345@nixpkgs.nixlore.dev>
In-Reply-To: <49716.rc312696456@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev> <49716.rc312696456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#discussion_r312700345
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchurl, unzip, atomEnv, makeDesktopItem,
> -  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret }:
> +  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,
> +  isInsiders ? false }:

Here's my overlay, not really deterministic but gets me my nightly releases.
```nix
vscode = (super.vscode.override {
    isInsiders = true;
  }).overrideAttrs(_: rec {
    name = "${pname}-${version}";
    pname = "vscode-insiders";
    version = "nightly";

    src = builtins.fetchurl {
      name = "VSCode_latest_linux-x64.tar.gz";
      url = "https://vscode-update.azurewebsites.net/latest/linux-x64/insider";
    };
  });
```
