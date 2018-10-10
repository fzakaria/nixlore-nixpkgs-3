From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Wed, 10 Oct 2018 16:18:38 +0000
Message-ID: <47631.rc224147295@nixpkgs.nixlore.dev>
In-Reply-To: <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224147295
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gnome3.defaultIconTheme
> +    gnome3.gsettings-desktop-schemas
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-good
> +    gst-plugins-ugly
> +    gst-plugins-base
> +  ]) ++ (with python3Packages; [

If you use `buildPythonApplication` these buildInputs 
```
++ (with python3Packages; [...
```
should be `propagatedBuildInputs`.
