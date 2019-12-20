From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Fri, 20 Dec 2019 15:32:27 +0000
Message-ID: <75840.rc360422874@nixpkgs.nixlore.dev>
In-Reply-To: <75840.rc360155443@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.rc360155443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r360422874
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

I understand that and I am not particularly happy about it, but these are binaries that `pandoc` calls, which heavily relies on `PATH`.

For `pdflatex` we can use the pandoc option `--pdf-engine=`, I'll look into that. There however doesn't seem to be an equivalent for `pandoc-citeproc`, maybe `--filter` could be used, I guess I'll try to achieve it this way.
