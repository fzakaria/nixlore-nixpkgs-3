From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust: fix building in debug mode
Date: Sun, 23 Jun 2019 18:20:02 +0000
Message-ID: <63666.c504775125@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666#issuecomment-504775125
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also mention $releaseDir in doc/languages-frameworks/rust.section.md?

Seems appropriate yeah.

> Maybe we should also mention this in the NixOS changelog for out-of-tree rust packages because people need to upgrade.

Hmm... If you want backward-compatibility we could set `CARGO_TARGET_DIR` so cargo doesn't build in `$sourceRoot/target` by default and then just `ln -s $releaseDir target/$buildType` for derivations that rely on that path?
