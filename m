From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sat, 03 Feb 2018 19:28:44 +0000
Message-ID: <34363.c362847292@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#issuecomment-362847292
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @boxofrox: I'd try it out. Do you use any feature from chrono from your "project" crate?

*chrono* 0.4.0 doesn't have any features to enable that I'm aware of.  *chrono* does depend on the *num* crate, and disables default features in *num* \[[1](https://github.com/chronotope/chrono/blob/master/Cargo.toml#L24)], likewise, *ndarray* disables default features of *num-complex* \[[2](https://github.com/bluss/rust-ndarray/blob/master/Cargo.toml#L28)].

However, *num* optionally depends on *num-complex* as a default feature or *complex* feature \[[3](https://github.com/rust-num/num/blob/master/Cargo.toml#L46)], but doesn't disable default features in *num-complex*.  So, here we might have a conflict:  `num -> num-complex(default)` and `ndarray -> num-complex(no-default)`, but I'm pretty sure *num* shouldn't be pulling in *num-complex* as a dependency in my project, since *chrono* disabled default features of its *num* dependency `chrono -> num(no-default) -> "no dep on num-complex"`.

I'll create an SSCCE on github and post a link.

\[1]: https://github.com/chronotope/chrono/blob/master/Cargo.toml#L24
\[2]: https://github.com/bluss/rust-ndarray/blob/master/Cargo.toml#L28
\[3]: https://github.com/rust-num/num/blob/master/Cargo.toml#L46

Full Cargo.toml (Click to expand)
```ini
[package]
authors = ["Justin Charette <charetjc@gmail.com>"]
name = "fuzzyd"
version = "0.13.1"
[[bin]]
name = "fuzzyd"
path = "src/bin/fuzzyd/main.rs"
[[bin]]
name = "fuzzy-debug"
path = "src/bin/fuzzy-debug.rs"
[dependencies]
as_num = "0.2.3"
assert_matches = "1.1.0"
bytes = "0.4.3"
chrono = "0.4.0"
clap = "2.23.3"
csv = "0.15.0"
error-chain = "0.11.0"
flexi_logger = "0.6.9"
futures = "0.1.13"
futures-cpupool = "0.1.8"
http-box = "0.1.5"
httparse = "1.2.2"
humansize = "1.0.1"
itertools = "0.7.6"
log = "0.4.1"
mysql_async = "0.12.0"
native-tls = "0.1.2"
ndarray = "0.11.1"
nom = "3.0.0"
revord = "0.0.2"
serde = "1.0.6"
serde_derive = "1.0.6"
serde_json = "1.0.2"
serde_yaml = "0.7.1"
textwrap = "0.9.0"
time = "0.1.37"
tokio-core = "0.1.7"
tokio-io = "0.1.1"
tokio-service = "0.1.0"
tokio-timer = "0.1.1"
tokio-tls = "0.1.2"
```
