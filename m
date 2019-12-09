From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Mon, 09 Dec 2019 20:15:37 +0000
Message-ID: <75054.rc355661631@nixpkgs.nixlore.dev>
In-Reply-To: <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r355661631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,60 @@
> +{stdenv, python37, python37Packages, gettext, qt5, fetchFromGitHub}:

There's no need to import both `python37` and `python37Packages`. Use here just `python` or `pythonPackages` and when you `callPackage`, use `python = `python3;`. Also, use just the `3` suffix in `callPackage` so it will use the latest and greatest Python version as time goes on.
