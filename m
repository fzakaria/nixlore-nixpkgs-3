From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 15:36:41 +0000
Message-ID: <64313.c508934968@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508934968
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like cargo emits the following warning when trying to build the old version of c_vec.
```bash
warning: path `/home/dna/t/c_vec-rs/src/c_vec.rs` was erroneously implicitly accepted for library `c_vec`,
please rename the file to `src/lib.rs` or set lib.path in Cargo.toml
```

So the patch should work, but someone needs to update the dependencies of way-cooler to avoid it breaking.
