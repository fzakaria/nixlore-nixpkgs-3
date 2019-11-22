From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mnist: init at 0.2.2
Date: Fri, 22 Nov 2019 09:20:28 +0000
Message-ID: <56518.rc349498749@nixpkgs.nixlore.dev>
In-Reply-To: <56518.patch.3097a72e58eb@nixpkgs.nixlore.dev>
References: <56518@nixpkgs.nixlore.dev> <56518.patch.3097a72e58eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56518#discussion_r349498749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mnist/default.nix b/pkgs/development/python-modules/mnist/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "mnist";
> +    rev = "${pname}-${version}";
> +    sha256 = "17r37pbxiv5dw857bmg990x836gq6sgww069w3q5jjg9m3xdm7dh";
> +  };
> +
> +  propagatedBuildInputs = [ numpy ] ++ lib.optional isPy27 mock;
> +
> +  checkInputs = [ pytest pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
