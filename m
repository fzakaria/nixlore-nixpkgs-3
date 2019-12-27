From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Fri, 27 Dec 2019 16:56:21 +0000
Message-ID: <76427.rc361704815@nixpkgs.nixlore.dev>
In-Reply-To: <76427.patch.673b12283613@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev> <76427.patch.673b12283613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#discussion_r361704815
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
> @@ -0,0 +1,40 @@
> +#use vscodeWithConfiguration and vscodeExts2nix to create vscode exetuable that when exits(vscode) will update the mutable extension file, which is imported when getting evaluated by nix.
> +{ pkgs                            ? import <nixpkgs> {}
> +, lib                             ? pkgs.lib
> +, writeShellScriptBin             ? pkgs.writeShellScriptBin
> +, extensionsFromVscodeMarketplace ? pkgs.vscode-utils.extensionsFromVscodeMarketplace
> +

I would return a second function with the user attributes below. These are the dependencies and below the function that the user wants to call.
