From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Untangle linux headers from glibc
Date: Thu, 16 Jun 2016 07:55:03 +0000
Message-ID: <16266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16266
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To better support other libc's I think we should make the dependency on linuxHeaders explicit. I propose we merge linuxHeaders with the linux package using the `outputs = ["dev", "out"]` attribute, and add linux as a dependency to all packages in the `pkgs/os-specific/linux` folder. Any breakage / build failure is a "pkg misplaced bug". This issue is meant to track the progress of this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16266
