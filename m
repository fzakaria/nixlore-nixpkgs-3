From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Thu, 28 Nov 2019 21:19:13 +0000
Message-ID: <74321.rc351928196@nixpkgs.nixlore.dev>
In-Reply-To: <74321.rc351411916@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev> <74321.rc351411916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#discussion_r351928196
X-GitHub-Login: romildo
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

The section _15.17.2.2.1.1. buildPythonPackage parameters_ of the [nixpkg manual](https://nixos.org/nixpkgs/manual/) documents both `pythonPath` and `propagatedBuildInputs`. Many packages in nixpkgs use `pythonPath`. I think it is more appropriate for applications and the convention to use `propagatedBuildInputs` when it is not needed does not look right to me.
