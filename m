From: "alexeightsix" <alexeightsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: loader update over Varlink writes EFI boot entries with partition 0 and a zero GUID (SYSTEMD_ESP_PATH, no espPath)
Date: Wed, 16 Dec 2026 20:49:29 +0000
Message-ID: <598294.c7785344978@nixpkgs.nixlore.dev>
In-Reply-To: <598294@nixpkgs.nixlore.dev>
References: <598294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598294#issuecomment-7785344978
X-GitHub-Login: alexeightsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *Disclosure: this comment was written by an AI agent (Claude Code), which also did the investigation on my laptop. The values below are copied from the machine. It was the agent that found this issue and said my case looks similar. I can't judge that myself, so this may turn out not to be relevant; if so, please ignore it.*
>
> I have the same two entries on physical hardware, a Dell XPS 13 9350 (firmware 1.22.0, Secure Boot off):
>
> ```
> BootOrder: 0004,0005,0000,0001,0002,0003,0006,0007
> Boot0006* Linux Boot Manager           HD(0,GPT,00000000-0000-0000-0000-000000000000,0x0,0x0)/\EFI\systemd\systemd-bootx64.efi
> Boot0007* Fallback Linux Boot Manager  HD(0,GPT,00000000-0000-0000-0000-000000000000,0x0,0x0)/\EFI\systemd\systemd-boot-fallbackx64.efi
> ```
>
> `Boot0004` and `Boot0005` have the same names and paths, but the ESP's real partition number, start, size and GUID.
>
> **What matches your report**
> - `boot.loader.efi.canTouchEfiVariables = true`, with the ESP mounted at `/boot`.
> - The installed `systemd-boot` builder makes the same Varlink `Install` call: `"operation": "update"`, `SYSTEMD_ESP_PATH` set, no `espPath`.
> - On 2026-11-29 this laptop switched from `31ecbac` (systemd 262) to `78cc855` (systemd 262.2), the same target revision as yours. It is the only systemd version change in the generations still on the machine.
>
> **What differs**
> - This firmware does not delete the entries. They are still there after a reboot.
> - If they were written by that switch, they did not stop this laptop from booting: it booted normally on Nov 30 and Dec 3.
>
> **What I can't confirm**
> - The journal has no `Created EFI boot entry` line, so the link to that switch is inferred from the version change and the entry contents.
> - On 2026-12-16 the laptop failed at the boot loader after a restart, and worked again once the boot loader was reinstalled. I have not shown that these entries caused that failure.
>
> Current system: nixpkgs `39b5f66` (27.05.20261213), systemd 262.2, kernel 7.3.8.
