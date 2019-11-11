From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Mon, 11 Nov 2019 22:17:42 +0000
Message-ID: <73158.rc344935400@nixpkgs.nixlore.dev>
In-Reply-To: <73158.rc344838190@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev> <73158.rc344838190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#discussion_r344935400
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -1,31 +1,33 @@
> [...]
> +    version = "2.0-unstable-2019-11-10";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "9419bc90ee6231590c4ae7acf1cf126cefbd0736942da7a6a1436946e80830e2";
> -  };
> +    disabled = !isPy3k; # only Python 3
> +    doCheck = false; # too many checks

Fair enough, this is just what the comment from the original derivation sounded like to me, my bad
