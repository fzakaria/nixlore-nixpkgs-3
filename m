From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode 1.43 breaks default extensions
Date: Thu, 02 Jul 2020 14:54:11 +0000
Message-ID: <83288.c653054289@nixpkgs.nixlore.dev>
In-Reply-To: <83288@nixpkgs.nixlore.dev>
References: <83288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83288#issuecomment-653054289
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same issue, and used the same workaround, except now even the workaround is not working.

It raises errors such as:

```
error: opening directory '/nix/store/51xyzwi3b7s4nwrsawnqvbz9yaa94bhm-vscode-extension-brettm12345-nixfmt-vscode-0.0.1/share/vscode/extensions': No such file or directory
(use '--show-trace' to show detailed location information)
```

Full trace:

```
error: while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'text' of the derivation 'activation-script' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'mkCmd' at /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/home-environment.nix:488:17, called from undefined position:
while evaluating the attribute 'data' at /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/lib/dag.nix:91:37:
while evaluating the attribute 'data' at /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/lib/dag.nix:85:9:
while evaluating the attribute 'data' at undefined position:
while evaluating anonymous function at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `home.activation.checkFilesChanged.data':
while evaluating the attribute 'mergedValue' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:395:28, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/files.nix':
while evaluating 'dischargeProperties' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:467:25, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'value' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:281:44:
while evaluating 'concatMapStrings' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/strings.nix:31:25, called from /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/files.nix:240:12:
while evaluating the attribute 'home.file' at undefined position:
while evaluating anonymous function at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `home.file':
while evaluating the attribute 'mergedValue' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:395:28, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/programs/vscode.nix':
while evaluating 'dischargeProperties' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:467:25, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:396:137:
while evaluating 'dischargeProperties' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:467:25, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:473:11:
while evaluating the attribute 'content' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/modules.nix:552:14:
while evaluating 'foldr' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/lists.nix:52:20, called from /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/programs/vscode.nix:89:9:
while evaluating 'fold'' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/lists.nix:55:15, called from /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/lists.nix:59:8:
while evaluating 'toPaths' at /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/programs/vscode.nix:81:19, called from /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/programs/vscode.nix:87:21:
while evaluating 'mapAttrsToList' at /nix/store/f9zx9v500hwx04i7w9ssq2x125xidpqd-nixpkgs-20.09pre224406.5f14d99efed/nixpkgs/lib/attrsets.nix:233:23, called from /nix/store/6q6dzhphhq6kl5fp95cppscpi6xyw649-master.tar.gz/modules/programs/vscode.nix:83:11:
opening directory '/nix/store/51xyzwi3b7s4nwrsawnqvbz9yaa94bhm-vscode-extension-brettm12345-nixfmt-vscode-0.0.1/share/vscode/extensions': No such file or directory
```
