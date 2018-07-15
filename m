From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson cannot build elementary-greeter
Date: Sun, 15 Jul 2018 19:17:51 +0000
Message-ID: <43577.c405111806@nixpkgs.nixlore.dev>
In-Reply-To: <43577@nixpkgs.nixlore.dev>
References: <43577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43577#issuecomment-405111806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue arises because our patch assumes things in `build_rpath` are paths
and we [reserve](https://github.com/NixOS/nixpkgs/blob/98792fe35152d3470929b40ad83359b605233a76/pkgs/development/tools/build-managers/meson/fix-rpath.patch#L9) the space for those starting with `/nix/store`. The greeter’s compositor passes `-Wl,-rpath,/nix/store/55glmm09b0ymx207sf0wa4vv1q74vvr3-mutter-3.28.2/lib/mutter` instead of just path so place is not reserved for it and issue occurs during installation.

Since `build_rpath` should be path according to the [measly documentation](https://github.com/mesonbuild/meson/blob/0.42.1/docs/markdown/Release-notes-for-0.42.0.md#added-build_rpath-keyword-argument), I would say we report this to `elementary-greeter` and focus on https://github.com/NixOS/nixpkgs/issues/42155.
