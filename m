From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Thu, 19 Mar 2020 19:31:14 +0000
Message-ID: <82949.rc395270368@nixpkgs.nixlore.dev>
In-Reply-To: <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev> <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#discussion_r395270368
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "page";
> +  version = "2.3.2";
> +
> +  src = fetchFromGitHub {

Looking at the source repo, it seems that they also include a small program to generate shell completions. You could consider installing the completion files. `installShellFiles` is really nice for installing them:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/install-shell-files.sh
