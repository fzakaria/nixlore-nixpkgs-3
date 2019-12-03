From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 11:59:57 +0000
Message-ID: <74874.rc353137615@nixpkgs.nixlore.dev>
In-Reply-To: <74874.rc353111031@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev> <74874.rc353111031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#discussion_r353137615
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

> Also, libcanberra is not needed on macos

Yeah, I know but neither is `libstartup_notification`, which is only used on X11 and it's handled the same way. I'm a total Nix noob, so I just went with what was already there. I don't know how to set `LD_LIBRARY_PATH` to the proper value in the wrapper. Any concrete help on how to improve this patch would be appreciated. Also feel free to submit a PR yourself if you like.
