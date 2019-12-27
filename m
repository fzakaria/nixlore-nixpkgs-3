From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Fri, 27 Dec 2019 16:44:18 +0000
Message-ID: <76427.rc361702602@nixpkgs.nixlore.dev>
In-Reply-To: <76427.patch.673b12283613@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev> <76427.patch.673b12283613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#discussion_r361702602
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
> @@ -0,0 +1,40 @@
> [...]
> +    extensionsToIgnore = nixExtensions;
> +    extensions = mutableExtensions;
> +    vscode = vscodeWithConfiguration;
> +  };
> +  code = writeShellScriptBin "code" ''
> +    ${vscodeWithConfiguration}/bin/code --wait "$@"
> +    echo 'running vscodeExts2nix to update ${mutableExtensionsFilePath}...'
> +    ${vscodeExts2nix}/bin/vscodeExts2nix > ${mutableExtensionsFilePath}

```suggestion
    ${vscodeExts2nix}/bin/vscodeExts2nix > ${toString mutableExtensionsFilePath}
```
this is to avoid having the path be added to the /nix/store
