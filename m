From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zola 0.9.0 doesn't build on darwin
Date: Sun, 17 Nov 2019 22:29:29 +0000
Message-ID: <72972.c554794824@nixpkgs.nixlore.dev>
In-Reply-To: <72972@nixpkgs.nixlore.dev>
References: <72972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72972#issuecomment-554794824
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that goes in the right direction, @dywedir! But it might be easier: cargo also has a mechanism of excluding files!

@Keats, I'm pinging you because zola fails to build on macOS with vendored dependecies. This is because sass-sys includes the original `libsass/test/e2e/unicode-pwd` files which happen to conflict after the unicode normalization that macOS applies.

Could I trouble you to release a new patch release of sass-sys that [excludes](https://doc.rust-lang.org/cargo/reference/manifest.html#the-exclude-and-include-fields-optional) this `libsass/test` directory in the Cargo.toml so it won't be part of the artifact on crates.io? If we then bump this dependency in zola (can be a local patch here first), it should build again.
