From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 20:42:00 +0000
Message-ID: <31137.rc148653632@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148602193@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148602193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148653632
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,64 +1,14 @@
> [...]
> -    cp -r usr/share $out
> -    substituteInPlace $out/share/applications/rambox.desktop \
> -      --replace Exec=\"/opt/Rambox/rambox\" Exec=rambox
> -  '';
> -
> -  postFixup = ''
> -    paxmark m $out/opt/Rambox/rambox
> -    wrapProgram $out/opt/Rambox/rambox --prefix PATH : ${xdg_utils}/bin

Fixed, thanks!
