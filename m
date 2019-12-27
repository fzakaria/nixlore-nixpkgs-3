From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Fri, 27 Dec 2019 16:39:37 +0000
Message-ID: <76427.rc361701686@nixpkgs.nixlore.dev>
In-Reply-To: <76427.patch.673b12283613@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev> <76427.patch.673b12283613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#discussion_r361701686
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-utils.nix b/pkgs/misc/vscode-extensions/vscode-utils.nix
> @@ -80,10 +73,24 @@ let
>    extensionsFromVscodeMarketplace = mktplcExtRefList:
>      builtins.map extensionFromVscodeMarketplace mktplcExtRefList;
>  
> -in
> +  vscodeWithConfiguration = (userParams : import ./vscodeWithConfiguration.nix {
> +   inherit lib vscode extensionsFromVscodeMarketplace writeShellScriptBin;
> +  } // userParams);

the parenthesis are not needed here
