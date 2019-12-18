From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Wed, 18 Dec 2019 17:11:50 +0000
Message-ID: <75840.rc359466497@nixpkgs.nixlore.dev>
In-Reply-To: <75840.rc359075176@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.rc359075176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r359466497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -1,33 +1,33 @@
> [...]
> -  propagatedBuildInputs = [ pip ];
> -
> -  buildInputs = [ pandoc texlive.combined.scheme-small haskellPackages.pandoc-citeproc glibcLocales ];
> +  propagatedNativeBuildInputs = [
> +    pandoc
> +    texlive.combined.scheme-small
> +    haskellPackages.pandoc-citeproc
> +    glibcLocales

you do not want to propogate binaries like this. If the package shells out to them, then you want to patch the call sights so that the package can work without having to wrap anything
