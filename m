From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Sun, 19 May 2019 18:43:38 +0000
Message-ID: <60668.c493781305@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-493781305
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff between the vendored dependencies:

https://gist.github.com/danieldk/52fff7bfb90a5bdbe7e914b0b37bda9d

Here the differences also seem to be missing dotfiles (e.g. `.travis.yml` and `.cargo_vcs_info.json`). I think this is the ~~vendor~~ upstream PR that changed this behavior:

https://github.com/alexcrichton/cargo-vendor/issues/137

(Edit: oops, I just saw that @dywedir already mentioned the associated commit.)
