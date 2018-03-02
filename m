From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 22:51:15 +0000
Message-ID: <36122.rc171983560@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171956456@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171956456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171983560
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    gtk3 libnotify dbus-python pygobject3 pynacl configparser
> +    requests requests_oauthlib future mock repoze_lru
> +    dateutil gobjectIntrospection networkmanager_openvpn six
> +    gdk_pixbuf
> +  ];
> +
> +  doCheck = false;

Added. It needs an X11 environment.
