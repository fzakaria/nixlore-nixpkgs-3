From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust: fix building in debug mode
Date: Wed, 17 Jul 2019 21:21:07 +0000
Message-ID: <63666.c512573452@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666#issuecomment-512573452
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, was looking for feedback on whether `CARGO_TARGET_DIR` was a better idea.

To itemize the concerns I'd like feedback on more specifically before proceeding:
- [ ] `CARGO_TARGET_DIR` is currently unset (and thus roughly defaults to `$sourceRoot/target`). Is setting it acceptable? This seems less likely to break existing derivations than moving `$releaseDir`.
- [ ] Re: Documenting/using `$releaseDir` as the way to find build outputs rather than hardcoding `target/release` - any sense in bikeshedding this into a less vague name while we're at it? There's nothing cargo/rusty about it and the build may not even be release mode!
- [ ] symlink `$releaseDir` to `$sourceRoot/target/release` to preserve compatibility with existing derivations seems like a good idea y/n?
- [ ] Should `CARGO_TARGET_DIR` and `$releaseDir` be relative to cwd (presumed to be `$sourceRoot`) or an absolute path? I'm not too familiar with stdenv conventions regarding this.
