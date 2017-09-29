From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Fri, 29 Sep 2017 19:34:14 +0000
Message-ID: <28459.c333218658@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-333218658
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greglearns this definitely works for nixpkgs. You need three points:

- [nixpkgs-mozilla](https://github.com/mozilla/nixpkgs-mozilla) overlay
- override rustPlatform for package

(both in `~/.config/nixpkgs/overlays` for nixpkgs case. You can do it in each default.nix instead, if you wish)

- typical default.nix for rust package

I.e. `rustfmt-nightly/default.nix` (named `rustfmt-nightly.nix` above):
```nix
{ stdenv, fetchFromGitHub, rustPlatform }:

rustPlatform.buildRustPackage rec {
  name = "rustfmt-nightly-${version}";
  version = "0.2.7";

  src = fetchFromGitHub {
    owner = "rust-lang-nursery";
    repo = "rustfmt";
    rev = "nightly-${version}";
    sha256 = "0xqjdq8g40nkqfrkzl9sj5fq5kqf09gp65zxy8dli4b1ic81lfs3";
  };

  depsSha256 = "0yniynv74v6amvjgiba9lczmshp9sl6qdm9qbblfw782hrkif10x";

  meta = with stdenv.lib; {
    description = "A tool for formatting Rust code according to style guidelines";
    homepage = https://github.com/rust-lang-nursery/rustfmt;
    license = with licenses; [ mit /* or */ asl20 ];
    maintainers = with maintainers; [ dywedir ];
    platforms = platforms.all;
  };
}
```
