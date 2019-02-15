From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Fri, 15 Feb 2019 12:32:50 +0000
Message-ID: <24697.c464033193@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-464033193
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer ‘I don't think we want to handicap our compilers’ — but the linker wrapper script already explicitly checks for `/usr/lib` &c. references and errors out, so the only thing that will come of the compiler picking up impure libraries is errors.  We've generally made a point in Nix and nixpkgs to try to enforce purity, or at least explicitly flag impurity; are we changing that policy now we have sandboxing?  We still don't have sandboxing everywhere (e.g. `nix-shell`).
