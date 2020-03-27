From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Fri, 27 Mar 2020 16:49:11 +0000
Message-ID: <83219.rc399403155@nixpkgs.nixlore.dev>
In-Reply-To: <83219.rc398125076@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev> <83219.rc398125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#discussion_r399403155
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles, Security }:
> +
> +buildGoModule rec {
> +  pname = "helm";
> +  version = "2.16.3";

Good catch, I never expected there will be a backport to helm 2 again
