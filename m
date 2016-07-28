From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorgserver / modesetting DDX built without Glamor support
Date: Thu, 28 Jul 2016 03:08:36 +0000
Message-ID: <17327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17327
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, xorgserver is built without `--enable-glamor` + `epoxy` as a dependency, which are needed to enable Glamor support in the in-built modesetting DDX. This is unfortunate, as modesetting with Glamor behaves better than the intel DDX on a decent proportion of Intel hardware.

I would submit a PR to fix this, but the Perl script used to generate `pkgs/servers/x11/xorg/default.nix` is pretty opaque to me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17327
