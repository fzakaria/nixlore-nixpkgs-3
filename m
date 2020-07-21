From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/activation/top-level.nix: allow overriding system.name
Date: Tue, 21 Jul 2020 18:07:43 +0000
Message-ID: <85638.c662020866@nixpkgs.nixlore.dev>
In-Reply-To: <85638@nixpkgs.nixlore.dev>
References: <85638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85638#issuecomment-662020866
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken eval of unstable-small: https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors
```
error: "\u001b[31;1merror:\u001b[0m\u001b[34;1m --- UndefinedVarError --- hydra-eval-jobs\u001b[0m\n\u001b[34;1mat: \u001b[33;1m(499:24)\u001b[34;1m in file: \u001b[0m/nix/store/bv0m96mpsr55m7ra3cnrq7jj981l54gm-source/nixos/modules/virtualisation/qemu-vm.nix\n\n   498|       mkOption {\n   499|         default = \"./${vmName}-efi-vars.fd\";\n      |                        \u001b[31;1m^\u001b[0m\n   500|         description =\n\nundefined variable '\u001b[33;1mvmName\u001b[0m'"
