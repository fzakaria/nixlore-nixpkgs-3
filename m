From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Sat, 15 Dec 2018 10:59:12 +0000
Message-ID: <52201.rc241946005@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r241946005
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "gif-for-cli";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "gif-for-cli";
> +    rev = "master";

This should point to a tag, or at least a specific commit. `master` can update any time and break the package.
