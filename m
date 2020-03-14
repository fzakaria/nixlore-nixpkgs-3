From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sat, 14 Mar 2020 19:52:45 +0000
Message-ID: <82609.rc392614609@nixpkgs.nixlore.dev>
In-Reply-To: <82609.r374749937@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev> <82609.r374749937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r392614609
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    pathsToLink = [ "/bin" "/etc" "/lib" "/share" ];
> +
> +    buildInputs = [
> +      cairo
> +      hicolor-icon-theme
> +    ];
> +
> +    propagatedBuildInputs = [

`polychromatic-tray-applet` needs to be wrapped with `lsusub` from `usbutils`.
