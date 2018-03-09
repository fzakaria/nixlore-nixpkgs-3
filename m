From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Fri, 09 Mar 2018 17:30:30 +0000
Message-ID: <36642.c371883332@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-371883332
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is better to use `meta.platforms` for uniformity. Re: unbreaking: first, we have a ton of PRs from macOS users «I have tested the package, please add `x86_64-darwin` to `meta.platforms`», and second, if `meta.platforms` vs. `meta.broken` can stop a user from trying to fix a Sage build — so be it, that user was not going to succeed anyway.
