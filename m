From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help w/ `pijul: 0.8.0 -> 0.10.0`: error: the lock file needs to be updated but --frozen was passed to prevent this
Date: Mon, 20 Aug 2018 19:36:46 +0000
Message-ID: <45367.c414436970@nixpkgs.nixlore.dev>
In-Reply-To: <45367@nixpkgs.nixlore.dev>
References: <45367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45367#issuecomment-414436970
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably that the cargo.lock is not in sync with the cargo.toml.
you need to patch one to match the other, for example with the newly merged https://github.com/NixOS/nixpkgs/pull/44981 cargoPatches attribute.
