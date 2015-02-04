From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino: new package (2nd attempt)
Date: Wed, 04 Feb 2015 23:10:51 +0000
Message-ID: <6159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Now without the "stdenv.glibc" reference (it broke on darwin). It seems
the dynamic linker finds libc/libm without it being explicitly in RPATH,
so we can just drop it.]

This commit adds the graphical Arduino IDE, built from the arduino-core
expression.

Also:
- Add libusb to RPATH for avrdude. Without this, avrdude is broken.
  Possible TODO: replace bundled avrdude with the one from nixpkgs.
- Use "cp -r ./build/linux/work/*", so example sketeches, the HTML
  reference documentation and the 'arduino' shell script that starts the
  IDE gets included.
- Make meta.description slightly more generic, to cover both GUI/core
  variants.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6159
base-commit: e14d39b97bdd08911eff64482ce3837e3a028ef1
