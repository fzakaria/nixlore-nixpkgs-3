From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Fri, 16 Nov 2018 11:03:44 +0000
Message-ID: <50450.rc234167529@nixpkgs.nixlore.dev>
In-Reply-To: <50450.rc234164155@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev> <50450.rc234164155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#discussion_r234167529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -127,6 +128,9 @@ in stdenv.mkDerivation rec {
>          # Replace xdg-settings and xdg-mime
>          ln -sf ${xdg_utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
>          ln -sf ${xdg_utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
> +
> +        wrapProgram "$out/bin/brave" \
> +          --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/

I tried that first, but unfortunately it doesn't do the trick. None of the other chromium-based browsers seem to use it, as well. (If you build the branch in its current state you should be able to see for yourself.)
Do you propose we use only the args from the hook as in rambox?
