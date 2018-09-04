From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer: init at v23
Date: Tue, 04 Sep 2018 17:24:16 +0000
Message-ID: <46045.rc214999803@nixpkgs.nixlore.dev>
In-Reply-To: <46045.rc214967747@nixpkgs.nixlore.dev>
References: <46045@nixpkgs.nixlore.dev> <46045.rc214967747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46045#discussion_r214999803
X-GitHub-Login: lschuermann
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

It'd be nice if the license is clearly indicated in the source repository. I don't know what this situation means in the context of nixpkgs, maybe some maintainer like @Mic92 can help out?
