From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Tue, 08 Jan 2019 11:50:17 +0000
Message-ID: <15339.c452271658@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-452271658
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @Ekleog see discussion https://github.com/NixOS/nixpkgs/pull/23648
1. A way to figure out `dontStripList` automagically is needed. Otherwise it adds a bit of complication to package.
2. To minimize whole world rebuilds, apply suggestion from https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271083104 about `--strip-all` for files in `libexec bin sbin`
3. Separate Hydra job to rebuild everything with this PR. Fix packages when needed
4. After this is merged, https://github.com/NixOS/nixpkgs/pull/23648  should be reverted
5. https://github.com/NixOS/nixpkgs/pull/31025 would become unneeded

So, it isn't an easy merge, requires time and patience. cc @Infinisil
