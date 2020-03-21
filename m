From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.spyder: 4.0.1 -> 4.1.1 (and unbreak with Python3)
Date: Sat, 21 Mar 2020 16:53:16 +0000
Message-ID: <83038.rc396008539@nixpkgs.nixlore.dev>
In-Reply-To: <83038.rc395969322@nixpkgs.nixlore.dev>
References: <83038@nixpkgs.nixlore.dev> <83038.rc395969322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83038#discussion_r396008539
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -47,6 +48,7 @@ buildPythonPackage rec {
>      mkdir -p $out/share/icons
>      cp spyder/images/spyder.svg $out/share/icons
>      cp -r $desktopItem/share/applications/ $out/share
> +    wrapProgram $out/bin/spyder* --prefix PYTHONPATH : "$PYTHONPATH"

It's because Spyder spawns new python processes which otherwise don't find the needed libraries.  I've added a comment in the code as well.
