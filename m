From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigurati?= =?utf-8?q?on,_vscodeExts2nix_a=E2=80=A6?=
Date: Tue, 24 Dec 2019 18:18:47 +0000
Message-ID: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on this [project](https://github.com/countoren/VSCodeEnv) 

#### Motivation for this change

Declarative configuration of vscode settings and extensions in a per project basis.

And I was trying to solve these problems:

- some extensions mutate the contents of their folder. Therefore, the nix store is not the best place for those extensions.

- being able to automatically get the extensions' information that nix needs to fetch them. Also, use vscode interface to manage the extensions while having a nix expression defining the extensions that are used for a project.

- VSCode Global configuration folder and globally enabled extensions.
 

#### Things done
created :
- vsCodeWithConfiguration - wrapper for vscode that:
  - copy extensions to local extensions dir. mutable extensions will get copied while nix extensions will get symlinked.
  - set user-data folder to the template path of the nix-shell in order to avoid global settings(those could be configured in nix) and symlink global settings.json and keybindings.json to the local one in the project's .vscode folder.

- updateSettings - shell script that creates or overrides all settings files in .vscode based on the nix expression. 
settings.json will be initialized with :   
```json 
{  
   "extensions.autoCheckUpdates": false,
  "extensions.autoUpdate": false,
  "update.mode": "none"
}
```

- vscodeExtensions2nix - with a vscode given as parameter, it will run with "--list-extensions" to output a valid nix expression that returns a list of sets of this expression (including sha).

- vscodeEnv - puts together vscodeWithConfiguration, vscodeExtensions2nix and updateSettings. Creates another wrapper above vscodeWithConfiguration which adds "--wait" flag in order to run vscodeExtensions2nix after vscode exits. vscodeExtensions2nix will update an expression file with the mutable extensions currently installed.

#### Notify maintainers

cc @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76427
base-commit: 4c910ed4d6824ac83c5a51a23ddff7a581f1c118
