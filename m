From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: init at 1.0.1, replace corebird
Date: Tue, 01 Oct 2019 17:02:21 +0000
Message-ID: <70168.rc330168549@nixpkgs.nixlore.dev>
In-Reply-To: <70168.patch.e1c7d2079336@nixpkgs.nixlore.dev>
References: <70168@nixpkgs.nixlore.dev> <70168.patch.e1c7d2079336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70168#discussion_r330168549
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ] ++ (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-bad (gst-plugins-good.override { gtkSupport = true; }) gst-libav ]);
> +
> +  postPatch = ''
> +    chmod +x data/meson_post_install.py # patchShebangs requires executable file
> +    patchShebangs data/meson_post_install.py
> +  '';
> +
> +  meta = {

personal preference
```suggestion
  meta = with stdenv.lib; {
```
