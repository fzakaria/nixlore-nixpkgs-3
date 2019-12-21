From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 16:19:17 +0000
Message-ID: <75247.rc360656567@nixpkgs.nixlore.dev>
In-Reply-To: <75247.rc360653678@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.rc360653678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r360656567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -1,53 +1,48 @@
> [...]
>    postBuild = ''
> -    wrapProgram $out/bin/sway --prefix PATH : "${swaybg}/bin"
> -  ''
> -  + optionalString withGTKWrapper "wrapGAppsHook";
> +    wrapProgram $out/bin/sway \
> +      --prefix PATH : "${swaybg}/bin" ${optionalString withGtkWrapper ''\
> +        "''${gappsWrapperArgs[@]}"
> +      ''}

I see, I had to read it twice to understand the intent (but I'm not yet comfortable with all Nix subtleties), maybe we could let a comment here ?
