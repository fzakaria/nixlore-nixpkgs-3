From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer: init at v23
Date: Tue, 04 Sep 2018 15:49:10 +0000
Message-ID: <46045.rc214969295@nixpkgs.nixlore.dev>
In-Reply-To: <46045.rc214967747@nixpkgs.nixlore.dev>
References: <46045@nixpkgs.nixlore.dev> <46045.rc214967747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46045#discussion_r214969295
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix b/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postPatch = '' rm build '';
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  buildInputs = [ plasma-framework kwindowsystem ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A fork of the default volume plasmoid with a Windows 7 theme (vertical sliders).";
> +    homepage = "https://github.com/Zren/plasma-applet-volumewin7mixer";
> +    license = licenses.gpl3;

I assumed the license from the packages for other distros mentioned in the README ([archlinux](https://aur.archlinux.org/packages/plasma5-applets-volumewin7mixer/) and [chakralinux](https://chakralinux.org/ccr/packages.php?ID=7763)).
