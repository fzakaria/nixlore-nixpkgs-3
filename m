From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 12:09:38 +0000
Message-ID: <74874.rc353141588@nixpkgs.nixlore.dev>
In-Reply-To: <74874.rc353111031@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev> <74874.rc353111031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#discussion_r353141588
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -67,6 +67,7 @@ buildPythonApplication rec {
>      (substituteAll {
>        src = ./fix-paths.patch;
>        libstartup_notification = "${libstartup_notification}/lib/libstartup-notification-1.so";
> +      libcanberra = "${libcanberra}/lib/libcanberra.so";

Awesome.
Start kitty and execute `tput bel` inside kitty. This will cause kitty to try to play a sound for which it will try to load the library.
