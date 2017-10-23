From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 16:36:06 +0000
Message-ID: <30399.c338719073@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338719073
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa: Yeah, you're correct.  It will not require restricted mode if you provide the hash:

https://github.com/NixOS/nix/blob/e2f9a61dc95f8f0ee51995ad88f4c5d5bd0e7740/src/libexpr/primops.cc#L1940

So I think then pre-Nix-1.12 `fetchFromGitHub` is the best solution and post-Nix-1.12 `fetchTarball` with the expected hash is the best solution
