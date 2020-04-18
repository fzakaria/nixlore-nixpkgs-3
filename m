From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sat, 18 Apr 2020 14:03:48 +0000
Message-ID: <85488.rc410701971@nixpkgs.nixlore.dev>
In-Reply-To: <85488.patch.4c538d022d7a@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.patch.4c538d022d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410701971
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/bootstrap.nix b/pkgs/development/compilers/ldc/bootstrap.nix
> @@ -0,0 +1,10 @@
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "1.19.0";

Was there a specific reason why the previous version is used for bootstrapping?
I can think of no technical reason but it would make it even easier if the same version is used for bootstrapping.
This way only one version specifier needs to exist.
