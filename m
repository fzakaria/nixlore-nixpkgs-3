From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: set run-time dep paths (fix #83885)
Date: Wed, 01 Apr 2020 07:54:52 +0000
Message-ID: <83932.rc401422308@nixpkgs.nixlore.dev>
In-Reply-To: <83932.patch.0f93c20c149c@nixpkgs.nixlore.dev>
References: <83932@nixpkgs.nixlore.dev> <83932.patch.0f93c20c149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83932#discussion_r401422308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive.nix b/pkgs/applications/kde/kdenlive.nix
> @@ -70,14 +70,25 @@ mkDerivation {
> [...]
>        substituteAllInPlace src/kdenlivesettings.kcfg
>      '';
> +  # Frei0r path needs to be set too or Kdenlive will complain. See:
> +  # https://github.com/NixOS/nixpkgs/issues/83885
> +  # https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-488849325
> +  postInstall = ''
> +    wrapProgram $out/bin/kdenlive --set FREI0R_PATH ${frei0r}/bin/frei0r-1
> +    wrapProgram $out/bin/kdenlive_render --set FREI0R_PATH ${frei0r}/bin/frei0r-1

Do avoid double wrapping I would use `qtWrapperArgs+=(--set FREI0R_PATH ${frei0r}/bin/frei0r-1)` instead.
