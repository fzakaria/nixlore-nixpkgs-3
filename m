From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 05:07:01 +0000
Message-ID: <75106.rc355100785@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.f3f1526c317c@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.f3f1526c317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355100785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1p8p3lhhiyk1xl9gpgq4vbchyz57v3w7hhvsj1r90zs3cckindl8";
> +  };
> +
> +  # Tests disabled because requires downloading additional files from s3
> +  # as well as having tensorflow and/or pytorch installed to perform them.
> +  doCheck = false;

please enable

```
  checkInputs = [ pytest ];
  # pretrained tries to download from s3
  checkPhase = ''
    cd transformers # avoid importing local files
    HOME=$TMPDIR pytest -k 'not pretrained_tokenizers'
  '';
```
