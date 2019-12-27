From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Fri, 27 Dec 2019 16:54:49 +0000
Message-ID: <76427.rc361704513@nixpkgs.nixlore.dev>
In-Reply-To: <76427.patch.673b12283613@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev> <76427.patch.673b12283613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#discussion_r361704513
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
> @@ -0,0 +1,40 @@
> [...]
> +, extensionsFromVscodeMarketplace ? pkgs.vscode-utils.extensionsFromVscodeMarketplace
> +
> +##User input
> +
> +, nixExtensions                   ? []
> +# if file exists will use it and import the extensions in it into this dervation else will use empty extensions list
> +# this file will be created/updated by vscodeExts2nix when vscode exists
> +, mutableExtensionsFile           ? ./extensions.nix

this argument should be provided by the user
