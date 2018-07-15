From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Sun, 15 Jul 2018 02:18:48 +0000
Message-ID: <42330.c405062477@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-405062477
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's good to build `schedutil` (probably as a module, like other governors), but it is not an alternative to `performance` and should not replace it. The default built into the kernel does not matter on NixOS anyway because `nixos-generate-config` configures `powerManagement.cpuFreqGovernor` that overrides it, [currently](https://github.com/NixOS/nixpkgs/blob/18.03/nixos/modules/installer/tools/nixos-generate-config.pl#L102) to `ondemand` or `powersave`; _this_ list may be changed to prefer `schedutil`. Note that the unset `powerManagement.cpuFreqGovernor` is [documented](https://github.com/NixOS/nixpkgs/blob/18.03/nixos/modules/tasks/cpu-freq.nix#L22) to mean `performance`.
