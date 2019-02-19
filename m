From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Tue, 19 Feb 2019 16:31:40 +0000
Message-ID: <50866.c465206808@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-465206808
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should `armv7l-unknown-linux-gnueabihf` be mapped to `armv7-unknown-linux-gnueabihf` (since that's the triple rust supports)?
also re: `target/release`, is it just a matter of adding:
```nix
"mv ${releaseDir} target/"
```
after `cargo build`?
this looks great BTW, can't wait!
