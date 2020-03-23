From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-multihash: init at 0.2.3
Date: Mon, 23 Mar 2020 17:09:28 +0000
Message-ID: <83203.rc396613724@nixpkgs.nixlore.dev>
In-Reply-To: <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
References: <83203@nixpkgs.nixlore.dev> <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83203#discussion_r396613724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multihash/default.nix b/pkgs/development/python-modules/py-multihash/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pytestrunner
> +    morphys
> +    base58
> +    six
> +    variants
> +    varint
> +    pytestcov
> +  ];

```suggestion
  nativeBuildInputs = [
      pytestrunner
  ];
  
  propagatedBuildInputs = [
    morphys
    base58
    six
    variants
    varint
  ];
  
  checkInputs = [
      pytestcov
   ];
```
