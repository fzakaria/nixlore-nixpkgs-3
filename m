From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 15 May 2020 06:01:00 +0000
Message-ID: <87853.c629045315@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-629045315
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`indent_size` for `.nix` files seems to be the the biggest problem by far:
https://github.com/NixOS/nixpkgs/blob/f6bfb371cba2b5a02f200c2747c1fe2c72bd782f/.editorconfig#L17-L19

I'd suggest disabling it for `nix` files as `nixpkgs-fmt` might be the better tool for this as lots of these files have somewhat odd patterns.

Using actions to enforce everything for non-nix files and indent_style/newlines/whitespace in nix files seems like decent win?
