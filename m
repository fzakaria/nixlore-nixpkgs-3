From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add autokey application
Date: Fri, 23 Feb 2018 14:22:42 +0000
Message-ID: <35392.rc170262908@nixpkgs.nixlore.dev>
In-Reply-To: <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev> <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392#discussion_r170262908
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/autokey/default.nix b/pkgs/tools/X11/autokey/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ xlib pyinotify dbus-python ];
> +
> +  pythonPath = with python3Packages;
> +                  [ dbus-python ];
> +
> +  meta = with stdenv.lib; {

Are you willing to maintain this package? 
If so please add yourself to `lib/maintainers.nix` and reference yourself in `meta.maintainers`.
