From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyhocon: init at 0.3.51
Date: Sat, 23 Mar 2019 11:10:02 +0000
Message-ID: <57025.rc268391007@nixpkgs.nixlore.dev>
In-Reply-To: <57025.patch.bfdf02c060e6@nixpkgs.nixlore.dev>
References: <57025@nixpkgs.nixlore.dev> <57025.patch.bfdf02c060e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57025#discussion_r268391007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "10l014br012fa583rnj3wqf6g9gmljamcwpw4snqwwg15i0dmkll";
> +  };
> +
> +  propagatedBuildInputs = [ pyparsing ];
> +
> +  checkInputs = [ setuptools pytest mock ];

```suggestion
  checkInputs = [ pytest mock ];
```
