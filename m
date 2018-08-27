From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 12:47:39 +0000
Message-ID: <45497.rc212961458@nixpkgs.nixlore.dev>
In-Reply-To: <45497.patch.fe28a84920ba@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.patch.fe28a84920ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212961458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    pname  = "pex";
> +    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
> +    inherit version;
> +  };
> +
> +  propagatedBuildInputs = [ setuptools wheel requests ];
> +

Blind guess:

```nix
checkInputs = [ pytest ];
```

to fix the build issues:
