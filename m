From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Sun, 16 Feb 2020 15:07:48 +0000
Message-ID: <79877.c586717353@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586717353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I like your idea of being able to have more domain-specific behavior with an implementation in Nix code. I think doing those suggestions here would decrease code readability a bit too much for now, and the current approach has some leeway for things like `python-28 -> python38/python27` still.

So, I'm kind of convinced this PR is a good idea because:
- Implementing this builtin into Nix with above patch would lose error location without workarounds
- Implementing this builtin into Nix with a `callPackageWith` would be very complex
- Doing this in Nix code directly is relatively simple and doesn't lead to worse errors
- Doing this in Nix code directly allows for more flexibility and domain-specifics in the future
- This PR has real benefits without any costs. Just because it doesn't implement these suggestions for all of Nix doesn't make those benefits any worse

Imo this can be merged after performance is confirmed to not be dramatically worse (which I doubt). And after some tests are added for the levenshtein functions
