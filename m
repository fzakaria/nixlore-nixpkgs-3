From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust update to 1.12.0
Date: Mon, 10 Oct 2016 16:33:52 +0000
Message-ID: <19428.c252673015@nixpkgs.nixlore.dev>
In-Reply-To: <19428@nixpkgs.nixlore.dev>
References: <19428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19428#issuecomment-252673015
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You likely need to update the bootstrap-binaries (in `bootstrap.nix`) too. Rust stable is bootstrapped from the previous stable version and uses a hack (a secret key) to enable nightly-features in the stable-compiler. If the secret key doesn't match, you get error messages exactly like this.
