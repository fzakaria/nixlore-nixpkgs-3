From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 08:10:52 +0000
Message-ID: <31150.c347445181@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347445181
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: I have a new version of carnix, that produces files directly suitable to be added to nixpkgs. Let me push that before merging.

Also, I'd like to solve @ben0x539's problems before this gets merged.

@ben0x539: the \*ring\* crate builds fine for me (NixOS, linux, x86-64). Could you run the following commands:

```
cargo new hello
echo "ring = \"*\"" >> hello/Cargo.toml
cd hello
cargo b --verbose
```

And paste here what cargo does. Also, can you run carnix on that crate and try to build it with nix, and compare the two commands?
