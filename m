From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/release.nix: Refactoring for better multi-system support
Date: Thu, 11 Jan 2018 15:38:14 +0000
Message-ID: <33749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33749
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, even if you pass `supportedSystems = [ "aarch64-linux" ]` you
end up with e.g. `nixos.iso_graphical.x86_64-linux` job. Using the new
forSubsetOfSystems avoids that.

This shouldn't affect the usual x86 trunk-combined jobset.

https://hydra.nixos.org/eval/1425558#tabs-removed for the effect on an aarch64-only jobset.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33749
base-commit: 13b4f440fc7accaf800345a81af548f8f89db08f
