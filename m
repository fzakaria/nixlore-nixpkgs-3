From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Tue, 24 Dec 2019 21:45:22 +0000
Message-ID: <76437.rc361226666@nixpkgs.nixlore.dev>
In-Reply-To: <76437.patch.ad8a430a3ae9@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev> <76437.patch.ad8a430a3ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#discussion_r361226666
X-GitHub-Login: primeos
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

Did this work? From looking at the code I would expect it to fail, due to the missing backslash in the line before.
