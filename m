From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: allow customizing tmpfs options
Date: Thu, 21 May 2026 16:15:33 +0000
Message-ID: <495404.rc3282676936@nixpkgs.nixlore.dev>
In-Reply-To: <495404.patch.72832467a562@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev> <495404.patch.72832467a562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404#discussion_r3282676936
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260521161533.oyQ9M3oIpKvaRhf36Xxr-sJKEcJOMAW-K7eu1M0_PdQ@z>

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1432,14 +1432,8 @@ in
> [...]
> -              "mode=1777"
> -              "strictatime"
> -              "nosuid"
> -              "nodev"
> -              "size=${toString config.boot.tmp.tmpfsSize}"
> -            ];
> +            # Sync with systemd's tmp.mount
> +            options = config.boot.tmp.tmpfsFinalOptions;

This will now set `huge=${cfg.tmpfsHugeMemoryPages}` and `rw` which weren't set before

I assume that's intentional, just pointing it out for other reviewers.

Fwiw, the `sync with systemd` part was introduced in 9eb540b807b0bb598352e550635c45c8a92d72b0, and it seems they went out of sync in 56d7e7492cbf
