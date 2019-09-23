From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vcard
Date: Mon, 23 Sep 2019 19:00:51 +0000
Message-ID: <69288.rc327278551@nixpkgs.nixlore.dev>
In-Reply-To: <69288.patch.ccaa45872a14@nixpkgs.nixlore.dev>
References: <69288@nixpkgs.nixlore.dev> <69288.patch.ccaa45872a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69288#discussion_r327278551
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bac00f830900ca983e02aa8cd8140109cea68a64bd582aece41ebd3f15dbce5a";
> +  };
> +
> +  checkInputs =  [ mock ];
> +  checkPhase = "python -m unittest discover test";

```suggestion
  checkPhase = "${python.interpreter} -m unittest discover test";
```

Plus of course adding it to the arguments in line 1.
