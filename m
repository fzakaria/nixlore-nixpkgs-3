From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Tue, 28 Jan 2020 17:28:55 +0000
Message-ID: <78286.c579364331@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-579364331
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem, this is my journalctl:

```
tammi 28 19:27:20 mats kernel: PM: suspend exit
tammi 28 19:27:20 mats kernel: PM: suspend entry (s2idle)
tammi 28 19:27:21 mats kernel: PM: Syncing filesystems ... done.
tammi 28 19:27:21 mats kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
tammi 28 19:27:21 mats kernel: OOM killer disabled.
tammi 28 19:27:21 mats kernel: Freezing remaining freezable tasks ... (elapsed 0.055 seconds) done.
tammi 28 19:27:21 mats kernel: Suspending console(s) (use no_console_suspend to debug)
tammi 28 19:27:21 mats kernel: e1000e: EEE TX LPI TIMER: 00000011
tammi 28 19:27:21 mats kernel: pci_pm_suspend(): e1000e_pm_suspend+0x0/0x50 [e1000e] returns -2
tammi 28 19:27:21 mats kernel: dpm_run_callback(): pci_pm_suspend+0x0/0x120 returns -2
tammi 28 19:27:21 mats kernel: PM: Device 0000:00:1f.6 failed to suspend async: error -2
tammi 28 19:27:21 mats kernel: PM: Some devices failed to suspend, or early wake event detected
tammi 28 19:27:21 mats kernel: iwlwifi 0000:02:00.0: Applying debug destination EXTERNAL_DRAM
tammi 28 19:27:21 mats kernel: iwlwifi 0000:02:00.0: Applying debug destination EXTERNAL_DRAM
tammi 28 19:27:21 mats kernel: iwlwifi 0000:02:00.0: FW already configured (0) - re-configuring
tammi 28 19:27:21 mats kernel: OOM killer enabled.
```
