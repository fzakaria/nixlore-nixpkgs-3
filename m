From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 15:13:04 +0000
Message-ID: <75247.rc360653678@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r360653678
X-GitHub-Login: primeos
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

This is pretty dirty tbh... :o The result should be fine, but the code is probably difficult to understand... I couldn't find a nicer way to write this (without adding more abstractions).
