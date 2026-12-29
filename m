From: "maxence-lefebvre" <maxence-lefebvre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: fix build with rust 1.100
Date: Tue, 29 Dec 2026 07:51:27 +0000
Message-ID: <608577.c8178597302@nixpkgs.nixlore.dev>
In-Reply-To: <608577@nixpkgs.nixlore.dev>
References: <608577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608577#issuecomment-8178597302
X-GitHub-Login: maxence-lefebvre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `moon` on x86_64-linux at 92fc641bc6a6307697839f624471db8b0cc3e695 with rustc 1.100.1.

- `git-url-parse-dyn-parser.patch` applies and `git-url-parse` 0.6.0 compiles.
- `moon --version` prints `moon 2.6.10`; `moonx --version` prints `moon-exec 2.6.10`.

The patch matches the code change in tjtelan/git-url-parse-rs#84.

The `Lint / redirects` failure is a 10 min timeout while checking out the repo, so it needs a re-run.
