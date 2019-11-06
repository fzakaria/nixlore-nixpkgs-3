From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: npyscreen: init at 4.10.5
Date: Wed, 06 Nov 2019 23:11:58 +0000
Message-ID: <72948.rc343377308@nixpkgs.nixlore.dev>
In-Reply-To: <72948.patch.76f6b6b15abb@nixpkgs.nixlore.dev>
References: <72948@nixpkgs.nixlore.dev> <72948.patch.76f6b6b15abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72948#discussion_r343377308
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/npyscreen/default.nix b/pkgs/development/python-modules/npyscreen/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "4.10.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vhjwn0dan3zmffvh80dxb4x67jysvvf1imp6pk4dsfslpwy0bk2";
> +  };
> +
> +  doCheck = false;

if tests aren't bundled with the pypi tarball, please grab from github https://github.com/npcole/npyscreen.

Tests are crucial to ensure that the package still works. You can disable the tests which don't work well within a sandbox
