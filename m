From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Sat, 26 Jan 2019 20:49:56 +0000
Message-ID: <54378.c457864872@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-457864872
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ArchWiki to the rescue](https://wiki.archlinux.org/index.php/Laptop/Lenovo#E_series) 

>Missing IVRS map in ACPI Table, add amd_iommu=pt ivrs_ioapic[32]=00:14.0 in kernel parameters. In order to get X to work correctly, add iommu=soft in kernel parameters (Linux 4.20 only). In order to get microsd (SDHCI) working, echo 'options sdhci debug_quirks2="0x8000"' > /etc/modprobe.d/sdhci.conf and change module load order MODULES=(sdhci sdhci_pci) in /etc/mkinitcpio.conf (line 7). Don't forget to run mkinitcpio -p linux afterwards.

I was also able to remove `noapic` and it now boots to GNOME.
