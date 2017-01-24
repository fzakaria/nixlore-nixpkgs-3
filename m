From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow "meta" and "src" to evaluate in broken derivations
Date: Tue, 24 Jan 2017 17:20:54 +0000
Message-ID: <22102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22102
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Occasionally we want to access attributes on derivations without actually building them. For instance, a Darwin-only derivation may want to share the same "src" attribute with a Linux-only derivation. Or we may want to determine what systems the platform builds on (see #21845).

This may not be very easy to implement. Assertions abort evaluation, so perhaps we need something, else like a setup hook error?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22102
