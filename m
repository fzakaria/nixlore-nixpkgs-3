From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.6.1 -> 0.7.0
Date: Fri, 07 Sep 2018 12:16:49 +0000
Message-ID: <46301.c419421421@nixpkgs.nixlore.dev>
In-Reply-To: <46301@nixpkgs.nixlore.dev>
References: <46301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46301#issuecomment-419421421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46301&attempt_id=291d509d-f77b-4220-8ba8-cdeeea7d895c)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages-libre.bcc, linuxPackages.bcc, linuxPackages_4_14.bcc, linuxPackages_4_18.bcc, linuxPackages_4_4.bcc, linuxPackages_4_9.bcc, linuxPackages_hardened.bcc, linuxPackages_latest-libre.bcc, linuxPackages_latest.bcc, linuxPackages_latest_hardened.bcc, linuxPackages_latest_xen_dom0.bcc, linuxPackages_latest_xen_dom0_hardened.bcc, linuxPackages_samus_4_12.bcc, linuxPackages_samus_latest.bcc, linuxPackages_testing_bcachefs.bcc, linuxPackages_xen_dom0.bcc, linuxPackages_xen_dom0_hardened.bcc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
