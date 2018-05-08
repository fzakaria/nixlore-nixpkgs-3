From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Tue, 08 May 2018 08:18:32 +0000
Message-ID: <40149.rc186649827@nixpkgs.nixlore.dev>
In-Reply-To: <40149.patch.76e57dd032bc@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev> <40149.patch.76e57dd032bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#discussion_r186649827
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -176,6 +183,12 @@ EOF
>      Prefix = ..
>      EOF
>      paxmark m $out/libexec/QtWebEngineProcess
> +  '' + ''

@Mic92 What do you think about this? Should it also be darwin only? Currently the build succeeds incorrectly on darwin, but it might also on linux: https://hydra.nixos.org/build/73282201/log
