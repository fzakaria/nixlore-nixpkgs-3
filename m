From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safety: init at 1.8.5
Date: Fri, 24 Jan 2020 00:20:32 +0000
Message-ID: <78258.rc370422606@nixpkgs.nixlore.dev>
In-Reply-To: <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev> <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258#discussion_r370422606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, packaging
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dparse";
> +  version = "0.4.1";
> +
> +  buildInputs = [ six pyyaml packaging ];

```suggestion
  propagatedBuildInputs = [ six pyyaml packaging ];
```
