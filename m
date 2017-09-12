From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Important CVE regarding bluethooth exploit
Date: Tue, 12 Sep 2017 21:52:35 +0000
Message-ID: <29289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29289
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There have been two recent CVEs (CVE-2017-1000250, CVE-2017-1000251 aka BlueBorne). While CVE-2017-1000251 seems to be mitigated partially by having CONFIG_CC_STACKPROTECTOR=y in the default kernel config, but the remote memory disclosure bug for unauthenticated(!) attackers in BlueZ (CVE-2017-1000250) seems to be more pressing for NixOS.

There has been no upstream release yet by the BlueZ project, but Ubuntu has patches for several versions. https://wiki.ubuntu.com/SecurityTeam/KnowledgeBase/BlueBorne

I guess it might be a good idea for someone with more experience to look into the issue and maybe backport/apply Ubuntu's or Redhat's patches to BlueZ and update the linux kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29289
