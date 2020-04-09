From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 22:05:08 +0000
Message-ID: <84522.c611775430@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-611775430
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using a kernel without the -hardened patch set with the profile might make sense (though none of the patches should break compatibility in a way you can't turn off), I don't think it makes too much sense to use a kernel without a hardened Kconfig at all; there's already settings in the profile that are tied to the kernel config. If the hardened profile is intended to be used with a vanilla kernel configuration, then e.g. we can't make assumptions about whether (unprivileged) userns is available, so we can't make rational system policy decisions (like the earlier decision to disable the Nix sandbox because of userns). Basically, I can't see a good reason to use the default kernel with the hardened profile other than compatibility reasons (like 32-bit emulation before that was added to the Kconfig), and if you're overriding things for compatibility reasons then you're inherently violating the assumptions the profile makes, so you're kind of on your own to begin with.

That said, I'm happy to restore them if you think it's better to keep the redundancy, but e.g. the -hardened defaults of [settings like `vm.mmap_min_addr`](https://github.com/anthraxx/linux-hardened/commit/ae6d85f437dddf8f5a9076019cdfbb7788a9c154) depend on the architecture and can evolve over time, so it'd require either additional logic or manual review on upgrades to avoid regressing security over what the upstream patch set provides.
