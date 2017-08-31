From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Thu, 31 Aug 2017 06:57:33 +0000
Message-ID: <24991.c326207781@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-326207781
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also one dirty hack I'm exploring is making only one `generate-nix-pkg` generation for every rust project that needs a subset of crate derivations. 

The master `toml` file would look something like this:

```
[lib]

[package]
name = "all_crates"
version = "0.0.0"

[dependencies]
capnp = "*"
nom = "*"
iron = "*"
mount = "*"
staticfile= "*"
# add more crates as needed
```
The above is the minimal needed information in order to run `cargo generate-lockfile`.

This allows users to pull in the latest crate derivations where needed (in combination with the above `xxx = xxx_y_y_y {};` indirection feature).

One downside to this approach is that you cannot include duplicate crate names in a `Cargo.toml` file. So:
```
capnp = "*"
capnp = "0.8.10"
capnp = "0.8.9"
```
will not work.
