From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Tue, 01 Oct 2019 21:11:21 +0000
Message-ID: <68296.c537232390@nixpkgs.nixlore.dev>
In-Reply-To: <68296@nixpkgs.nixlore.dev>
References: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296#issuecomment-537232390
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it do renaming [only over crate names](https://github.com/NixOS/nixpkgs/pull/68296/files#diff-8a4eb609f35e1485456f9c5c8ced5848R21), without considering crate version.

This seems to cause problem when a crate depends on multiple versions of the same named crate.
For example:
```toml
a = { version = "0.1", package = "libc" }
b = { version = "0.2", package = "libc" }
```

We cannot even provide a proper `crateRenames` in this case.

@danieldk
