From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 07:25:19 +0000
Message-ID: <64313.c508904261@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508904261
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, researching the issue some more it seems like if there's a
```toml
[lib]
name = "c_vec"
```
Then cargo will allow a source file with the name src/c_vec, but if that line is missing from the toml then we shouldn't allow it.

So my fix won't work in general, but the current behaviour is wrong as well.
