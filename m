From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Move lib/udev/hwdb.d to a separate output
Date: Wed, 03 Feb 2016 13:28:10 +0000
Message-ID: <12799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12799
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the `hwdb.bin` file generated  from the source files in `hwdb.d` is part of the system closure (#12724), it would be nice to put `hwdb.d` in a separate systemd output to reduce closure size.

Probably we should drop `allowSubstitutes = false;` on the `hwdbBin` derivation to prevent the `hwdb.d` output from being downloaded in the common case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12799
