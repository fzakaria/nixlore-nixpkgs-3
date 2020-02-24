From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for non-default bins
Date: Mon, 24 Feb 2020 14:23:23 +0000
Message-ID: <80869.c590343441@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869#issuecomment-590343441
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07:09 23.02.20, Alex Crawford wrote:
> In my case, I’m trying to package sccache-dist separately from sccache
> (which is already packaged by someone else). Both sccache and
> sccache-dist are designed to be used on their own or in conjunction,
> so I think it makes sense to allow these to be installed
> independently. If I were to use `--bins` in the sccache-dist
> derivation, that would cause a conflict with the sccache derivation
> (both would install `sccache`).

Wow. I wasn't aware that `cargo` would handle it like that. Looking at
the `Cargo.toml` of the project it seems like it should be able to build
both binaries (with different names):


```toml
[[bin]]
name = "sccache"

[[bin]]
name = "sccache-dist"
required-features = ["dist-server"]
```

In that case that flag actually makes sense but probably is also worth
an upstream (as in cargo) bug. It should just create the `sccache-dist`
bin with the proper name as defined in the `Cargo.toml`.


LGTM :+1:
