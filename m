From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Sun, 12 Jan 2020 22:48:27 +0000
Message-ID: <75840.rc365617359@nixpkgs.nixlore.dev>
In-Reply-To: <75840.rc360155443@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.rc360155443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r365617359
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -1,33 +1,34 @@
> [...]
> +  postPatch = ''
> +    # set pandoc path statically
> +    sed -i '/^__pandoc_path = None$/c__pandoc_path = "${pandoc}/bin/pandoc"' pypandoc/__init__.py
> 
> -  propagatedBuildInputs = [ pip ];
> +    # add pandoc's dependencies to PATH
> +    cat >> pypandoc/__init__.py << EOF
> +    os.environ["PATH"] = "${haskellPackages.pandoc-citeproc}/bin" + os.pathsep + "${texlive.combined.scheme-small}/bin" + os.pathsep + os.environ.get("PATH", "")

I am already using that approach, if you check out the most recent diff. Basically I ignore all (possible) run time dependencies except for `pandoc` itself in `pypandoc` and add the required run time dependencies to `PATH` for `uberwriter` using `wrapGAppsHook`.

This is probably the simplest solution to the problem I described in my post below, athough maybe not the best one possible.
