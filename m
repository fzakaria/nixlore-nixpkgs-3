From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 03:34:24 +0000
Message-ID: <53261.rc244907602@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244907602
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url = "https://github.com/egh/ledger-autosync/archive/v${version}.tar.gz";
> +    sha256 = "603d768c2b56c0238ee0abc9fb54ffb7cfac7573ffc484db3d94e211e9cf5453";
> +  };
> +  name = "ledger-autosync";

```suggestion
  pname = "ledger-autosync";
```
`pname` and `version` get combined into `name`.

I'd also prefer if you ordered them like
```
pname = "...";
version = "...";

src =
...
```

Also consistent whitespacing and ordering as you did in `fuzzywuzzy`.
