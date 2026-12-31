From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 17:35:23 +0000
Message-ID: <607250.rc5111356460@nixpkgs.nixlore.dev>
In-Reply-To: <607250.rc5109726473@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.rc5109726473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5111356460
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +    install -Dm644 crates/app/assets/icons/app/mdm-symbolic.svg \
> +      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg
> +
> +    wrapProgram $out/bin/misterdownloadmanager \
> +      --set MDM_PROGRAM $out/bin/misterdownloadmanager \
> +      --suffix PATH : ${lib.makeBinPath runtimeTools} \
> +      --suffix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
> +  '';

added declarative native messaging manifests for Firefox, Chromium, and Chrome (and turned off startup auto-registration)
