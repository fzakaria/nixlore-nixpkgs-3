From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: add asOf helper
Date: Mon, 23 Jan 2017 14:29:08 +0000
Message-ID: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this on IRC a while back. It's currently using import-from-derivation which isn't ideal, but works fine in practice, and allows us to request specific versions of nixpkgs. I often use something like this inside local default.nix to guarantee that multiple developers are using the exact same versions of dependencies and to get fine-grained control over when we upgrade them. As I mention in the comment, `fetchTarball` would have nicer behavior here, but at least for my uses, I need to lock down the sha256, so I figured I'd stick with this until a new version of Nix that supports a locked-down `fetchTarball` is released.

I'd probably mandate that this not be used anywhere inside nixpkgs, but it can be really nice when depending on nixpkgs from external projects.

I wasn't sure which parameters to pass through (the `inherit system config platform;` thing I have right now). Just naming all the parameters we pass into top-level.nix and passing them in doesn't work, probably due to the factoring out of the fixed points and impurities that @Ericson2314's been doing recently. Open to suggestions on how to do that better.

cc @edolstra @shlevy @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22058
base-commit: 24fed4d344852549489072ead8cd1e079e87e02b
