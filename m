From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sun, 27 Oct 2019 18:28:01 +0000
Message-ID: <70995.rc339356742@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r339356742
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/deeptools/default.nix b/pkgs/applications/science/biology/deeptools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    sha256 = "08p36p9ncj5s8qf1r7h83x4rnmi63l3yk6mnr3wgpg2qgvwl0hji";
> +  };
> +
> +  propagatedBuildInputs = [ numpy numpydoc scipy py2bit pybigwig pysam matplotlib plotly deeptoolsintervals ];
> +
> +  checkInputs = [
> +    pytest numpy numpydoc scipy py2bit pybigwig pysam matplotlib plotly deeptoolsintervals

propagatedBuildInputs will also appear in the checkPhase
```suggestion
    pytest
```
