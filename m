From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-katex: init at 0.5.1
Date: Tue, 10 Mar 2020 17:09:09 +0000
Message-ID: <74345.rc390473738@nixpkgs.nixlore.dev>
In-Reply-To: <74345.patch.29edca679197@nixpkgs.nixlore.dev>
References: <74345@nixpkgs.nixlore.dev> <74345.patch.29edca679197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74345#discussion_r390473738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-katex/default.nix b/pkgs/development/python-modules/sphinxcontrib-katex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0qssq2qc12rnwb6yhw3xj69cwij3jp3sqzwb6n85qp36g4vxrkb6";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  # There are no unit tests
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "sphinxcontrib.katex" ];
```
