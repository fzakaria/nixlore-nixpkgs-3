From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strongswan: replace kmod with config.system.sbin.modprobe
Date: Mon, 15 Jun 2015 09:46:14 +0000
Message-ID: <8343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8343
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in #5492, NixOS's `strongSwan` module needs to use `modprobe` so it [puts](https://github.com/NixOS/nixpkgs/blob/4bb1e611a2ac12ceb309566e44a172149aeb7539/nixos/modules/services/networking/strongswan.nix#L121) `kmod` in the `PATH`. I noticed errors in the journal saying that certain kernel modules weren't loaded. When I replaced `kmod` with `config.system.sbin.modprobe` the errors disappeared.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8343
