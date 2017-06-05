From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.systemd is broken
Date: Mon, 05 Jun 2017 14:22:20 +0000
Message-ID: <26402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26402
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `pythonPackages.systemd` fails with multiple errors of this kind. I traced the error down to a specific commit using `git bisect`.

```
In file included from /nix/store/4l1q9zgym35y70nkk7jw6hvlq9x8a4hb-systemd-233-dev/include/systemd/sd-messages.h:23:0,
                 from systemd/id128.c:23:
systemd/id128-constants.h:84:46: error: incompatible type for argument 3 of 'add_id'
 add_id(m, "SD_MESSAGE_DNSSEC_DOWNGRADE_STR", SD_MESSAGE_DNSSEC_DOWNGRADE_STR) JOINER
                                              ^
systemd/id128.c:101:12: note: expected 'sd_id128_t {aka union sd_id128}' but argument is of type 'char *'
 static int add_id(PyObject *module, const char* name, sd_id128_t id) {
            ^
error: command 'gcc' failed with exit status 1
```

### Steps to reproduce

- checkout dfebb66f657240e5448a98d9efc90d4c66825274
- `nix-build -A pythonPackages.systemd`

## Technical details

* System: Arch Linux, Kernel 4.11.2-1-ARCH
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre-git
* Sandboxing enabled: yes

CC @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26402
