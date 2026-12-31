From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:21:24 +0000
Message-ID: <609431.rc5108661728@nixpkgs.nixlore.dev>
In-Reply-To: <609431.patch.4ffe27505b7f@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.patch.4ffe27505b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108661728
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112124.x3iPsJmKJmwThN8SkOxaoPG5LIfQ5t5T8dUMYliz2pE@z>

> diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "9.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "librelane";
> +    repo = "minitcl-python";
> +    tag = "v${finalAttrs.version}";
> +    fetchSubmodules = true;

```suggestion
    # ...
    fetchSubmodules = true;
```
Please add a short comment explaining what submodule(s) we need and why
