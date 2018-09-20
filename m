From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Thu, 20 Sep 2018 21:44:12 +0000
Message-ID: <47059.rc219327356@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r219327356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andyholmes";
> +    repo = "gnome-shell-extension-gsconnect";
> +    rev = "v${version}";
> +    sha256 = "0dynq5b2vrp54r9k6fpc81qjmr2qv1nbbyn4khrjxv283q7w3h7q";
> +  };
> +
> +  # TODO: Missing "dbus-1"

D-Bus is not required – it is only used for obtaining install path, but there is a [more convenient fallback](https://github.com/andyholmes/gnome-shell-extension-gsconnect/blob/dccdfa1a63e33f505e38f7d2667c79ff6addd8b1/meson.build#L90).
