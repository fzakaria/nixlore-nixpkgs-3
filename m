From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Thu, 25 Oct 2018 19:08:48 +0000
Message-ID: <40587.c433170369@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-433170369
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I've found a last little bug in the software (at least on this execution path :-) )

To put it briefly:
when Cargo.toml has `crate-type = ["staticlib", "cdylib", "dylib" ]` shared objects are not generated :  **doesn't work**
when Cargo.toml has `crate-type = ["cdylib", "dylib" ]` shared objects are generated : **works**

For detailed steps to reproduce please go here: https://nest.pijul.com/pmeunier/carnix/discussions/16
