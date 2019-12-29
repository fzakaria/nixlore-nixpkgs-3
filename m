From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Sun, 29 Dec 2019 17:44:15 +0000
Message-ID: <76624.rc361863681@nixpkgs.nixlore.dev>
In-Reply-To: <76624.patch.7fc2b2ad7e30@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev> <76624.patch.7fc2b2ad7e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#discussion_r361863681
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
> @@ -0,0 +1,40 @@
> +#use vscodeWithConfiguration and vscodeExts2nix to create vscode exetuable that when exits(vscode) will update the mutable extension file, which is imported when getting evaluated by nix.
> +{ pkgs                            ? import <nixpkgs> {}

Don't really see the point of re-importing `nixpkgs` here, most of the things here are already given (besides `vscode-utils.extensionsFromVscodeMarketplace`) which could be easily added.
