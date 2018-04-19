From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /nix/store/.links is 29G
Date: Thu, 19 Apr 2018 05:52:51 +0000
Message-ID: <39135.c382618649@nixpkgs.nixlore.dev>
In-Reply-To: <39135@nixpkgs.nixlore.dev>
References: <39135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39135#issuecomment-382618649
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is used for `nix-store --optimise`. It contains content-hash-named hardlinks to all the files in the store for deduplication purposes. It uses approximately as much space as the entire store, but these are hardlniks to things that are in store anyway, so it is the same space, not additional space.
