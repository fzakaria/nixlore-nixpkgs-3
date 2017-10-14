From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Sat, 14 Oct 2017 14:07:40 +0000
Message-ID: <30088.c336637068@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336637068
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Maybe I missunderstood but if you use `cargo-vendor` to fetch the sources to `/somepath/vendor` and then add the following to `.cargo/config`

```
[source.crates-io]
registry = 'https://github.com/rust-lang/crates.io-index'
replace-with = 'vendored-sources'

[source.vendored-sources]
directory = '/somepath/vendor'
```

It will find all the dependencies it needs. So I don't think there is a need for a local registry.

I did some quick tests and doing cargo-vendor twice gives the same result (time stamps differ tough).
