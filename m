From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 15:01:03 +0000
Message-ID: <74874.rc353229170@nixpkgs.nixlore.dev>
In-Reply-To: <74874.rc353111031@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev> <74874.rc353111031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#discussion_r353229170
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -67,6 +67,7 @@ buildPythonApplication rec {
>      (substituteAll {
>        src = ./fix-paths.patch;
>        libstartup_notification = "${libstartup_notification}/lib/libstartup-notification-1.so";
> +      libcanberra = "${libcanberra}/lib/libcanberra.so";

Updated the PR :)
