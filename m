From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 16:22:23 +0000
Message-ID: <7272.c92950381@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92950381
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I don't understand... why would I want the Hydra sources in the store?
All files needed by Hydra should be inside the built package (which, in my real `configuration.nix`, I pass to the Hydra module via the `package` argument). You can see my real `configuration.nix` in my 3rd comment.

To answer your question, this is how I am evaluating it:

`NIX_PATH=/nixdev:nixos-config=/root/test.nix  nixos-rebuild dry-build --show-trace`

This is the result:

```
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at "/nixdev/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nixdev/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nixdev/nixpkgs/lib/modules.nix":69:29, called from "/nixdev/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nixdev/nixpkgs/lib/modules.nix":160:26, called from "/nixdev/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nixdev/nixpkgs/lib/modules.nix":164:36, called from "/nixdev/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nixdev/nixpkgs/lib/lists.nix":54:18, called from "/nixdev/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nixdev/nixpkgs/lib/modules.nix":86:27, called from "/nixdev/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":88:49, called from "/nixdev/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
```
