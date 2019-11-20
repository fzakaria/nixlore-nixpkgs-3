From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Wed, 20 Nov 2019 01:51:48 +0000
Message-ID: <65429.c555798645@nixpkgs.nixlore.dev>
In-Reply-To: <65429@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#issuecomment-555798645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 I took liberty to further simplify the expression. The "cd $src" line is actually not needed after `unpackPhase` creates a copy of the source code and harmful in cases when user tries to add `patches` or override `src` to point to a tarball. Also "install -m644" doesn't do anything for us, the write bit will be reset by Nix for files in the store. An "install -m444" would be fine, but we are already doing "cp" on some directories, so we might as well stick with it.
