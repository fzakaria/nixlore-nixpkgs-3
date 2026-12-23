From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ratspeak: 1.1.1 -> 2.0.2
Date: Wed, 23 Dec 2026 10:32:56 +0000
Message-ID: <606033.c7989172369@nixpkgs.nixlore.dev>
In-Reply-To: <606033@nixpkgs.nixlore.dev>
References: <606033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606033#issuecomment-7989172369
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223103256.qCY3n3Q0Fz4dt7jG1xMiNT0qiK12XjjfLg3DKw9nH-4@z>

@drupol I can't push to your branch (no write access to your fork), so the two commits are here: https://github.com/eldios/nixpkgs/commits/fix/ratspeak-core-review

- ratspeak-core: `withExperimentalVoice` now selects the host features, and the license covers the PolyForm Noncommercial bridge crates. Siblings are pinned by the commits from `release/dependency-set.json`.
- ratspeak: reuses `ratspeak-core.host.srcs`, drops the voice flag that no longer did anything, runs the two `standalone_lock` tests with `python3`, and the update script now updates both packages from the pin file.

Built on x86_64-linux with and without voice; `nixpkgs-vet` and the formatter pass. I kept your skip of `secrets_leave_no_copies_behind`: it does fail here, serde_json frees its scratch buffer without zeroizing. Worth reporting upstream.
