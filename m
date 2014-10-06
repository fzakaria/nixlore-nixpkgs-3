From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gzip and others implicitly rely on xz utility, which is inconsistent with the manual's description of the stdenv
Date: Mon, 06 Oct 2014 05:46:55 +0000
Message-ID: <4393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4393
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the manual to see if `xz` is supposed to be in the `stdenv`, and it isn't listed: http://nixos.org/releases/nixpkgs/nixpkgs-14.10pre50084.b360955/manual/#idm140483923405568.

It looks like this commit added the `xz` dependency: https://github.com/NixOS/nixpkgs/commit/51a6b27cc7bd70819927337e0b5505b446ad19b3#diff-f98fdb70c813cc44cd5600f4a059ee25

and the `stdenv` seems to go out of its way to make `xz` available: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L226

Judging by other packages (libvorbis) using `xz` archives implicitly without depending on them, I'd be inclined to say that this is a problem with the manual, but I'm not sure whether it's just a `stdenv` scope creep.

I mostly noticed this because I'm making a pure `stdenv` for darwin (yay!) and was surprised to find that I needed `xz` to build `gzip`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4393
