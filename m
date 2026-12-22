From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: remove unused libgcrypt
Date: Tue, 22 Dec 2026 12:58:27 +0000
Message-ID: <604647.c7951777357@nixpkgs.nixlore.dev>
In-Reply-To: <604647@nixpkgs.nixlore.dev>
References: <604647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604647#issuecomment-7951777357
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffoscope does show `libgcrypt` is referenced in `/nix/store/h2knf2i9b1f15climggb4nyia5wd1gyx-psi-plus-1.5.2140/lib/psi-plus/plugins/libotrplugin.so` before this PR.  However, i think this is an artifact of build scripts and not actually required.

https://github.com/psi-plus/psi-plus-snapshots/blob/8c5536a6873c58b8a82953cd16cfb2306bc445bd/plugins/generic/otrplugin/qca-otr/README.md?plain=1#L53-L55
> The normal Psi OTR plugin now uses qca-otr/QCA and no longer links libotr, libgcrypt or libgpg-error at runtime.

We should be able to also remove `libgpg-error` if i am reading this correctly.
