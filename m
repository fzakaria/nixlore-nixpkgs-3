From: "bruceadams" <bruceadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 branch wifi failure (regression)
Date: Tue, 16 Feb 2016 10:50:14 +0000
Message-ID: <12361.c184623468@nixpkgs.nixlore.dev>
In-Reply-To: <12361@nixpkgs.nixlore.dev>
References: <12361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12361#issuecomment-184623468
X-GitHub-Login: bruceadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this problem as well, where running an upgrade for 15.09 breaks WiFi. Before the upgrade (when WiFi was working) I had

```
Linux version 3.18.24 (nixbld1@machine) (gcc version 4.9.3 (GCC) ) #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970
```

After upgrading (no WiFi) I had

```
Linux version 3.18.25 (nixbld@localhost) (gcc version 4.9.3 (GCC) ) #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970
```

`journalctl` for the failure shows

```
iwlwifi 0000:02:00.0: Detected Intel(R) Dual Band Wireless AC 7265, REV=0x210
...
iwlwifi 0000:02:00.0: Failed to start INIT ucode: -110
iwlwifi 0000:02:00.0: Failed to run INIT ucode: -110
```

The suggestion of using Linux 4.1 avoids the problem for me as well. Thanks @CMCDragonkai! To be precise, I added this to my `/etc/nixos/configuration.nix`:

```
boot.kernelPackages = pkgs.linuxPackages_4_1;
```
