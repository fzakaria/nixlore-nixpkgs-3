From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raiseorlaunch: init at 2.3.3
Date: Tue, 22 Oct 2019 03:00:03 +0000
Message-ID: <71520.rc337316213@nixpkgs.nixlore.dev>
In-Reply-To: <71520.rc337316035@nixpkgs.nixlore.dev>
References: <71520@nixpkgs.nixlore.dev> <71520.rc337316035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71520#discussion_r337316213
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raiseorlaunch/default.nix b/pkgs/applications/misc/raiseorlaunch/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "2.3.3";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "3d694015d020a888b42564d56559213b94981ca2b32b952a49b2de4d029d2e59";
> +  };
> +
> +  doCheck = false;

if the pypi package doesn't include tests, please pull from github.

Tests are really important in maintaining a package, and verifying that it's still correct even when upstream packages get bumped.
