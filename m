From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VM tests broken with 4.14 kernel on host
Date: Tue, 29 Jan 2019 10:02:48 +0000
Message-ID: <54876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54876
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This weekend I upgraded some hydra.nixos.org machines (`t4a`, `t4b`) after a longer time to fresh 18.09 749a3a0d00b (kernel 4.14.95), and almost all VM tests running on them got broken by this.  Switching to 4.19 kernel resolved the problems.

The problems themselves were random errors appearing quickly anywhere: assertions, loader errors, kernel traces, etc. (different on each run) leading to the VM test failing or hanging.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54876
