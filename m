From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv can't run installers
Date: Sun, 27 Jan 2019 00:25:39 +0000
Message-ID: <54647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54647
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unfortunately, sometimes there is no way to avoid proprietary software with a custom installer. Currently `buildFHSUserEnv` cannot accommodate such packages as it offers no way to allow the user to run the installer within the chroot during its construction.

Ideally `buildFHSUserEnv` would accept another attribute (call it `extraSetupCommands`) which would be run within the chroot after it has been built.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54647
