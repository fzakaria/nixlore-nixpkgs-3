From: "dps-910" <dps-910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Mon, 17 Aug 2020 13:06:41 +0000
Message-ID: <82032.c674869822@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-674869822
X-GitHub-Login: dps-910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-env -i rtl88x2bu` won't work, as that influences nothing over the system.
> 
> `boot.extraModulePackages = with config.boot.kernelPackages; [ rtl88x2bu ];` Should work, but perhaps could you give us more context @dps910? Also, to make sure your channels are updated, could you tell us if this command (run by root) works?
> 
> ```
> # nix search -u rtl88x2bu
> ```

I updated my channels with `nix-channel --update` and then I did `sudo nix search -u rtl88x2bu`. It showed me a lot of packages 
```* nixos-unstable.linuxPackages-libre.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_14.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_19.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_4.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_9.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_5_4.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_5_7.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardkernel_4_14.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardkernel_latest.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest-libre.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_xen_dom0.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_xen_dom0_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_testing_bcachefs.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_xen_dom0.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_xen_dom0_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver
```
