From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 22:57:01 +0000
Message-ID: <42932.c402314920@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402314920
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> However, both ways will be visible in `nix-shell`, which may be as undesirable as hardening was before #28029.

> I fail to get the meaning out of this sentence.

Sorry for being obscure! I imagine that a common scenario when `CLICOLOR_FORCE` is undesirable is when e.g. developers work in `nix-shell`, they expect that `some-program | grep … | awk …` produces plain output (without color escape codes), but `CLICOLOR_FORCE` makes `some-program` unexpectedly output colors to the pipe.

---

> Any reason for sandbox not to allocate a `pty` (to enable colors for all builders in a generic way)?

This idea sounds good!
