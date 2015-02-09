From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CONFIG_IRQ_REMAP in default kernel configuration
Date: Mon, 09 Feb 2015 15:51:25 +0000
Message-ID: <6264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6264
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any particular reason why interrupt remapping isn't enabled by default?

There is workaround by using  allow_unsafe_interrupts=1 option of vfio_iommu_type1, but it's not ideal and can lead to crash of the host or escalate their privileges on the host (VM's on NixOS are running as root user; it can be changed in qemu.conf).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6264
