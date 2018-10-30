From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm-settings-manager: init at 2018-10-19
Date: Tue, 30 Oct 2018 09:43:43 +0000
Message-ID: <48873.rc229235437@nixpkgs.nixlore.dev>
In-Reply-To: <48873.rc229233967@nixpkgs.nixlore.dev>
References: <48873@nixpkgs.nixlore.dev> <48873.rc229233967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48873#discussion_r229235437
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix b/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --replace 'DESTINATION usr/share' "DESTINATION share"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A full configuration manager for JWM";
> +    homepage = https://joewing.net/projects/jwm;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

As JWM is an X11 WM, I guess macOS support for editing its configuration is not too useful, even if possible.
