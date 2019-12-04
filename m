From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Wed, 04 Dec 2019 22:02:41 +0000
Message-ID: <74927.r327184453@nixpkgs.nixlore.dev>
In-Reply-To: <74927@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#pullrequestreview-327184453
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Building `bitwarden_rs` breaks for me with the following failure:

```
bitwarden_rs>    Compiling bitwarden_rs v1.0.0 (/build/source)
bitwarden_rs>    Compiling subtle v2.2.2
bitwarden_rs> error: You need to enable one DB backend. To build with previous defaults do: cargo build --features sqlite
bitwarden_rs>   --> build.rs:12:5
bitwarden_rs>    |
bitwarden_rs> 12 |     compile_error!("You need to enable one DB backend. To build with previous defaults do: cargo build --features sqlite");
bitwarden_rs>    |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
bitwarden_rs>    Compiling data-encoding v2.1.2
bitwarden_rs>    Compiling quoted_printable v0.4.1
bitwarden_rs> error: aborting due to previous error
bitwarden_rs> error: could not compile `bitwarden_rs`.
bitwarden_rs> warning: build failed, waiting for other jobs to finish...
bitwarden_rs> error: build failed
bitwarden_rs> builder for '/nix/store/znfdg3299j5mhq87y1p6mdxlc92l41vg-bitwarden_rs-1.13.0.drv' failed with exit code 101
```
