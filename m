From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli: init at 1.4.0
Date: Sun, 01 Sep 2019 03:52:41 +0000
Message-ID: <67865.c526883744@nixpkgs.nixlore.dev>
In-Reply-To: <67865@nixpkgs.nixlore.dev>
References: <67865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67865#issuecomment-526883744
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diesel unfortunately has [Rust's equivalent of `-Werror`](https://github.com/rust-unofficial/patterns/blob/master/anti_patterns/deny-warnings.md), making the build fail without the patch to remove the `deny(warnings`. I don't know if there's a better way around this. Oddly, `cargo install diesel_cli` works with the newer rustc, but I don't know why.
