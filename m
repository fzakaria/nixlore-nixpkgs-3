From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Cleanup fhs-chrootenv's environment and workaround Steam's sound issues
Date: Mon, 09 Mar 2015 14:37:10 +0000
Message-ID: <6730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6730
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds locale support in FHS chrootenv, reworks environment, unifies and refactors /etc and finally workarounds Steam and its games' PulseAudio sound issues.

One controversial thing this uses is storing absolute symlinks like "/host-etc/passwd" in Nix store; this allows to greatly unify code between `fhs-chrootenv` and `fhs-userenv`.

Also this makes FHS chroot less NixOS-specific; if someone has used it in just Nix, they should have less issues now.

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6730
base-commit: 46e5a39cdc4cc1f6a5414bffa5f039fc20f95f39
