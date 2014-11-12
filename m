From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to boot with kernel setting INTEL_IOMMU_DEFAULT_ON
Date: Wed, 12 Nov 2014 10:59:44 +0000
Message-ID: <4956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4956
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this kernel setting, introduced with commit d88c5eed1d7cb2a6fcd0b10881133b7a79e00a37 I'm unable to boot my system. I get errors like `dmar: DRHD: handling fault status reg 3` . I'm using a Intel 520 Series SSD.

It took me a while to target the problem down to this commit. Got some help from @7c6f434c .

As a workaround I can use intel_iommu=off .

@wkennington Why do we need this enabled per default ? If I understand this setting correct it's a feature for VM's . But to use this feature I must be able to boot my real machine first :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4956
