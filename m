From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm-settings-manager: init at 2018-10-19
Date: Tue, 30 Oct 2018 09:36:56 +0000
Message-ID: <48873.rc229233116@nixpkgs.nixlore.dev>
In-Reply-To: <48873.patch.b348f8568fd3@nixpkgs.nixlore.dev>
References: <48873@nixpkgs.nixlore.dev> <48873.patch.b348f8568fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48873#discussion_r229233116
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix b/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libXpm
> +    libGL
> +    fltk
> +    hicolor-icon-theme
> +    which

Is `which` really used at runtime? If not, it belongs in `nativeBuildInputs`.
