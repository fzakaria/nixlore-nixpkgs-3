From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 29 Nov 2017 22:33:02 +0000
Message-ID: <31150.rc153935598@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153935598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,373 @@
> [...]
> +         mv target/link.sorted target/link
> +
> +         tr '\n' ' ' < target/link > target/link_
> +         LINK=$(cat target/link_)
> +       fi
> +
> +      mkdir -p target/bin
> +      echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do

~~I was scratching my head, what this `sed` command does:~~

```diff
- echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
+ echo "${crateBin}" | head -n 1 | tr ',' '\n' | while read BIN; do
```

**UPDATE** the above does something else.
