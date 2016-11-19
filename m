From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium does not start with grsec
Date: Sat, 19 Nov 2016 03:30:04 +0000
Message-ID: <20540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20540
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just read through #17460 and feel like we have gone through this before but when I start `chromium` using a grsec kernel, I get the following:
```
[6050:6050:1118/222352:FATAL:setuid_sandbox_host.cc(157)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/a1i5ri2lpj0cbx5jv81mn8l79q4vbbsm-chromium-54.0.2840.100-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.
#0 0x000c1b36801e <unknown>
#1 0x000c1b37fe9e <unknown>
#2 0x000c1c4e6e46 <unknown>
#3 0x000c19ffc885 <unknown>
#4 0x000c19ffb844 <unknown>
#5 0x000c19ffbe2e <unknown>
#6 0x000c19ca5e05 <unknown>
#7 0x000c19ca9841 <unknown>
#8 0x000c19ca1294 <unknown>
#9 0x000c1af7c53d <unknown>
#10 0x000c1af7b811 <unknown>
#11 0x000c19a7e10a <unknown>
#12 0x0355ca9c02e0 __libc_start_main
#13 0x000c19a7dfaa <unknown>

[1]    6050 abort      chromium
```
Note that the chmod is 555
```
ls -la  /nix/store/a1i5ri2lpj0cbx5jv81mn8l79q4vbbsm-chromium-54.0.2840.100-sandbox/bin/__chromium-suid-sandbox
-r-xr-xr-x 4 root root 22752 Dec 31  1969 /nix/store/a1i5ri2lpj0cbx5jv81mn8l79q4vbbsm-chromium-54.0.2840.100-sandbox/bin/__chromium-suid-sandbox
```
### Steps to reproduce
- Run grsec kernel, grsec module enabled
- `nix-env -i chromium`
- `chromium`

## Technical details
* System: 17.03.git.775a729 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre95730.ba73dbb"

/cc @joachifm @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20540
