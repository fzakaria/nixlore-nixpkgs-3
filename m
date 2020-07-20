From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Mon, 20 Jul 2020 20:14:15 +0000
Message-ID: <85398.c661309432@nixpkgs.nixlore.dev>
In-Reply-To: <85398@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#issuecomment-661309432
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks better,
that magic hash is the hash of the cargo crates which are needed to build this project. The alternative would be to package all the dependencies for this project separately. cargoSha256 is therefore the hash of all dependencies.
Sadly the hash is somehow impure which means it changes quite often and is locally cached by the users then so they never realize it, when it gets invalidated.
