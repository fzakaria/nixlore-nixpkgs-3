From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration: don't try to figure out active targets ourselves
Date: Sun, 26 Feb 2017 20:08:33 +0000
Message-ID: <23224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23224
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead we use default.target, which mostly has the same behavior, but allows us to start up new services during boot, as needed by amazon-init (and presumably cloud-init if people used it much for NixOS). See https://github.com/NixOS/nixpkgs/issues/23221 for more info.

My main concern is targets that have been spun up manually, so we might still need some of the old logic in place. @bennofs also raises a concern about using it during `rescue.target` or the like. I imagine it'll need a bit of tweaking before going in, because in theory we can also affect the default unit by passing in `systemd.unit` on the kernel command line.

cc @edolstra @aszlig @shlevy @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23224
base-commit: 9dbeca2240591bf690b5bce6b8fb57a2521b6c80
