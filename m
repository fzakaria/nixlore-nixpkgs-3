From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 17:32:39 +0000
Message-ID: <17083.c233707380@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233707380
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI you can verify if an expression is deterministic/correct like this
```
nix-build --check -K -E 'with import <nixpkgs> {}; fetchpatch { url = https://github.com/libgd/libgd/commit/502e4cd873c3b37b307b9f450ef827d40916c3d6.patch; sha256 = "0gawr2c4zr6cljnwzhdlxhz2mkbg0r5vzvr79dv6yf6fcj06awfs"; }'
```
