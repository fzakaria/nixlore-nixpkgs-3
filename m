From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.borgbackup fails
Date: Mon, 19 Aug 2019 09:04:51 +0000
Message-ID: <64471.c522480818@nixpkgs.nixlore.dev>
In-Reply-To: <64471@nixpkgs.nixlore.dev>
References: <64471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64471#issuecomment-522480818
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `keyutils` is not able to build the static library.

krb5 has a conditional to disable `keyutils` on bionic and llvm
https://github.com/NixOS/nixpkgs/blob/5ad0677aec2455e664992d93d063d5cb34a32e2f/pkgs/development/libraries/kerberos/krb5.nix#L44

We could either add a musl condition there, or apply cross-compilation tweaks to keyutils. ([Gentoo seem to has this.](https://github.com/gentoo-mirror/musl/blob/ed1d6c9e030e8d31548d18f3de4fb10de1c882f4/sys-apps/keyutils/keyutils-1.5.10.ebuild#L67-L71))
