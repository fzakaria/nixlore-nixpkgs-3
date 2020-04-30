From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 will not power off on Ryzen 1700x
Date: Thu, 30 Apr 2020 11:51:34 +0000
Message-ID: <86360.c621784884@nixpkgs.nixlore.dev>
In-Reply-To: <86360@nixpkgs.nixlore.dev>
References: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360#issuecomment-621784884
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably running into the MWAIT bug in the Zen1 architecture:

```
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)
Apr 29 17:20:18 ryzen kernel: [Firmware Bug]: ACPI MWAIT C-state 0x0 not supported by HW (0x0)

```

Found this kernel bug that suggests https://bugzilla.kernel.org/show_bug.cgi?id=196683

settings `idle=halt` in the kernel commandline. I'll try that now
