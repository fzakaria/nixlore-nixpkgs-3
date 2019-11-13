From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pefile: init at 2019.4.18
Date: Wed, 13 Nov 2019 23:54:25 +0000
Message-ID: <68424.rc346064883@nixpkgs.nixlore.dev>
In-Reply-To: <68424.patch.145d5a9b3427@nixpkgs.nixlore.dev>
References: <68424@nixpkgs.nixlore.dev> <68424.patch.145d5a9b3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68424#discussion_r346064883
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pefile/default.nix b/pkgs/development/python-modules/pefile/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "a5d6e8305c6b210849b47a6174ddf9c452b2888340b8177874b862ba6c207645";
> +  };
> +
> +  # cannot import tests
> +  doCheck = false;

```nix
# Test data encrypted
doCheck = false;

# Verify import still works
pythonImportsCheck = [ "pefile" ];
```
