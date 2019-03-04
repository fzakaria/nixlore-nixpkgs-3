From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: Fix documentation example for `jupyter.kernels`
Date: Mon, 04 Mar 2019 21:14:04 +0000
Message-ID: <56415.rc262244994@nixpkgs.nixlore.dev>
In-Reply-To: <56415.patch.3ef7f98dcc49@nixpkgs.nixlore.dev>
References: <56415@nixpkgs.nixlore.dev> <56415.patch.3ef7f98dcc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56415#discussion_r262244994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -118,15 +118,15 @@ in {
>            in {
>              displayName = "Python 3 for machine learning";
>              argv = [
> -              "$ {env.interpreter}"
> +              "${env.interpreter}"

You need `"''${env.interpreter}"` for it not to be evaluated
