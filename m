From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldpd service is broken (NixOS 18.09)
Date: Sun, 05 Aug 2018 15:24:41 +0000
Message-ID: <44507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44507
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On the nixpkgs master, the lldpd service will not run since upstream commit https://github.com/vincentbernat/lldpd/commit/b0ca585f627aad476604a11bd356b842c664fb84. It still works in NixOS 18.03.


### Steps to reproduce
The option "services.lldpd.enable = true;" will result in the lldpd service failing to start due to "ExecStartPre=/bin/mkdir -p /var/run/lldpd (code=exit, status=203/EXEC)".




## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09.git.cc1d821 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44507
