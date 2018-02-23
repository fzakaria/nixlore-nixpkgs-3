From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add autokey application
Date: Fri, 23 Feb 2018 14:15:43 +0000
Message-ID: <35392.rc170261046@nixpkgs.nixlore.dev>
In-Reply-To: <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev> <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392#discussion_r170261046
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/autokey/default.nix b/pkgs/tools/X11/autokey/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "https://github.com/autokey/autokey/archive/v${version}.tar.gz";
> +    sha256 = "619c5b93c015ab79176f98d6a0a17f14706cf23e9b79d5ffc5c0295b2ec88612";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ xlib pyinotify dbus-python ];
> +
> +  pythonPath = with python3Packages;
> +                  [ dbus-python ];

It's probably sufficient to only add `dbus-python` in `propagatedBuildInputs`.
