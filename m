From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Sun, 08 Sep 2019 17:19:39 +0000
Message-ID: <68296.c529223409@nixpkgs.nixlore.dev>
In-Reply-To: <68296@nixpkgs.nixlore.dev>
References: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296#issuecomment-529223409
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found and fixed a bug while preparing a PR for `crate2nix` to support renames: the lookup should be by `crateName` and not `libName`, otherwise this breaks when `crateName != libName`. I have also added a test for this case.
