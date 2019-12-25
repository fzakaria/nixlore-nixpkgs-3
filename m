From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Wed, 25 Dec 2019 16:33:07 +0000
Message-ID: <76437.rc361326193@nixpkgs.nixlore.dev>
In-Reply-To: <76437.rc361226666@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev> <76437.rc361226666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#discussion_r361326193
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -41,7 +42,7 @@ in symlinkJoin {
>      wrapProgram $out/bin/sway \
>        --prefix PATH : "${swaybg}/bin" ${optionalString withGtkWrapper ''\
>          "''${gappsWrapperArgs[@]}"
> -      ''}
> +      ''} ${optionalString withNvidia "--add-flags --my-next-gpu-wont-be-nvidia"}

@primeos Yes it somehow worked :smile:
