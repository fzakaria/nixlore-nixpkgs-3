From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:40:53 +0000
Message-ID: <609431.rc5108786396@nixpkgs.nixlore.dev>
In-Reply-To: <609431.rc5108661728@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.rc5108661728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108786396
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231114053.h2_IwRWShS6Ns921UnW1Jeer4n9wctwXtjboJM1dRiE@z>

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

The submodule was tcl, I removed it and added a postPatch to use Nix's own tcl.
