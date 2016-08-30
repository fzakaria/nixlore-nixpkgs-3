From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Tue, 30 Aug 2016 09:03:40 +0000
Message-ID: <18102.c243377884@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243377884
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see an obvious impurity in the `Cargo.toml` of `cargo` right now - the only candidate I can find is the `rust-installer` submodule in `src/`. Last commit was 7 days ago. The `fetch-cargo-deps` script contains a `TODO: Test with git submodules`, so it might be related. I'll try to investigate into this some more.
