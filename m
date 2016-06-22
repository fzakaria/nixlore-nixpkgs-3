From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tcsh seems to hang in `iconv_open`
Date: Wed, 22 Jun 2016 14:20:18 +0000
Message-ID: <16424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16424
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `tcsh` and running `tcsh` via full path leads to a hanging `tcsh` process consuming a CPU core. Apparently the process enters an `iconv_open` library call and never leaves it.
### Steps to reproduce
```
$(nix-build --no-out-link '<nixpkgs>' -A ltrace)/bin/ltrace -n1 -S -f env -i $(nix-build --no-out-link '<nixpkgs>' -A tcsh)/bin/tcsh < /dev/null
```
Expected: process finishes.

Observed: process hangs inside `iconv_open`

Without `ltrace` I can get a backtrace using `gdb`, it points to `__wcsmbs_load_conv` called from `mbrtowc` from `mbtowc`.
## Technical details
- System: NixOS: 16.09.git.06d3636 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.06d3636

latest git commit for Nixpkgs/NixOS: ffd2afd89d856545e1aae86b4e63c4e903ba7e47

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16424
