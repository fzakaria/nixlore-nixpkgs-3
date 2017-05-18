From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ovmf: split firmware image files
Date: Thu, 18 May 2017 14:45:39 +0000
Message-ID: <25896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25896
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OVMF closure is huge, while we often only need `OVMF{,_CODE,VARS}.fd`.

See https://github.com/NixOS/nixpkgs/issues/25854

Not sure about why `dontPatchELF` now seems to be necessary for the build to pass, nor have I tested with Xen, so this is still WIP.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25896
base-commit: e000fb05dba84ea28dc3edaa3ad664b4a2500f29
