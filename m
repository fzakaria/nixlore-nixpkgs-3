From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hackage-packages: keep versioned aliases for default packages
Date: Wed, 13 Apr 2016 00:53:44 +0000
Message-ID: <14643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14643
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apparently, the "default" version of a hackage package doesn't have an alias with its proper version. This can cause problems when using newer versions, that become default.
### Steps to reproduce

The example is a current breakage with emacs2nix

0c0aa0413a43bcd4d2e1a6e57997bb5cb7a27262 makes aeson 0.11.1.4 the default, but gets rid of `aeson_0_11_1_4` in the process. https://github.com/ttuegel/emacs2nix/blob/201f59f0d12d6e2ba1122b9247d0d110cfdb3680/shell.nix#L14 however, already depends on that name.
## Technical details
- System: 16.09-pre-01141a2b8d914a90 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09-pre-ba221e4f00074840

cc @ttuegel @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14643
