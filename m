From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Mon, 01 Aug 2022 22:40:11 +0000
Message-ID: <30742.c1201803905@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-1201803905
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get rid of broken `cargo vendor` for the purpose of `buildRustPackage`?

We could reconstruct repository at `$HOME/.cargo` instead of `./vendor` directory (akin to `$HOME/.m2` is reconstructed for java projects, which lack any `maven vendor`).
