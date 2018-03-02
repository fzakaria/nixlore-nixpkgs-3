From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 23:04:48 +0000
Message-ID: <36122.rc171985589@nixpkgs.nixlore.dev>
In-Reply-To: <36122@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171985589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ wrapGAppsHook pytestrunner ];
> +
> +  propagatedBuildInputs = [
> +    gtk3 libnotify dbus-python pygobject3 pynacl configparser
> +    requests requests_oauthlib future mock repoze_lru
> +    dateutil gobjectIntrospection networkmanager_openvpn six
> +    gdk_pixbuf
> +  ];

It would be nice if you split these up into python and non-python dependencies. Just add a comment such as `# non-python dependencies`.
Alternatively, get rid of the single `with pythonPackages;` above and split the list into two list where one has `with pythonPackages;`. This has the advantage of avoiding problems when a global package has the same name as a python package.
