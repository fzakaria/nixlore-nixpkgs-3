From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Wed, 27 Nov 2019 17:19:42 +0000
Message-ID: <74321.rc351411916@nixpkgs.nixlore.dev>
In-Reply-To: <74321.patch.9f1b240f9d6d@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev> <74321.patch.9f1b240f9d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#discussion_r351411916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman-notify/default.nix b/pkgs/tools/networking/connman/connman-notify/default.nix
> @@ -1,38 +1,28 @@
> [...]
> -  buildInputs = [
> -    pythonPackages.python
> -    pythonPackages.dbus-python
> -    pythonPackages.pygobject2
> -    pythonPackages.pygtk
> -    pythonPackages.notify
> -  ];
> +  pythonPath = with python3Packages; [ dbus-python pygobject3 ];

I believe we should use propagatedBuildInputs. Though, tbh, nothing is going to depend on application. So it's just a convention to follow because of all the other packages.
