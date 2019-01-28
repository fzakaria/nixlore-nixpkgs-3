From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Mon, 28 Jan 2019 09:14:51 +0000
Message-ID: <41103.c458050050@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-458050050
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where to post this trick, I just want to write down some experience I've had into merging 2 configs.
I usually run tests on kernels in VMs but from times to times, it's more practical to run them in the host (when custom userspace components are involved for instance).

It turns out that I've had some problems with merging the config from my (development) test kernel and the one from my host. I've tried concating nix's `extraConfig`. Turns out kernel config is a complex beast and even with the adequate `preferBuiltin` and `autoModules` options of buildLinux, I still reached a non valid configuration. I had some success running `make menuconfig`, looking at the "selected by" entry and force values for these options. Yet myu kernel was still missing some drivers to make it run on my host. I thus decided to stop trying to merge configs via nix and discovered the scripts/kconfig/merge_config.sh script which allows to merge fragments via:
KCONFIG_CONFIG=out.config scripts/kconfig/merge_config.sh main.config fragment.config

I tried to merge the 2 full configs (from my VM with the experimental settings and the other being my host config with the correct drivers enabled). At first I got surprised that the merge was removing the drivers I desperately wanted but the output explains a bit the results. Comments such as `# CONFIG_TULIP_MWI is not set` are interpreted as `CONFIG_TULIP_MWI` disabled hence it was disabled during the merge. As I wanted the union of configs rather than their intersection, 
I edited the command with vim `:g/is not set$/d` to keep only items I wanted.

I mention this because with the lack of automated dependency resolution, it can be hard to build the desired .config file and I believe scripts/kconfig/merge_config.sh could prove to be a helpful (interactive) way to fix/help build new kernel configs.
