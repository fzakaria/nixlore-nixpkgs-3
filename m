From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 18:34:41 +0000
Message-ID: <30399.c338755114@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338755114
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa: I think it's better to be conservative about when we enable the `fetchTarball` path, even if that means that we miss a few cases like `1.12pre5619_346aeee1` or a hypothetical `1.11.*` version that supports `fetchTarball` with a hash.  More generally, I'd prefer to recommend code that is slightly less optimal and always succeeds rather than slightly more optimal but sometimes fails in certain corner cases.  These little corner case failures add up in the Nix ecosystem and ruin the user experience so I don't want to add to the pile

The code is sufficiently self-describing that users can easily delete the pre-Nix-1.12 fallback case if they care enough
