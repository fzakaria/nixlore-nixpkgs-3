From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] haskell: try to fix #41340
Date: Wed, 06 Mar 2019 20:20:33 +0000
Message-ID: <56608.c470261128@nixpkgs.nixlore.dev>
In-Reply-To: <56608@nixpkgs.nixlore.dev>
References: <56608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-470261128
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm seeing the same limit. Interesting that we aren't hitting it more often. On macOS you don't hit this at all because clang isn't setting an environment variable like gcc. When we did hit this on macOS, it was always at linking, but I suspect that binutils doesn't pass those through an env var avoiding this limit.

Do you have an example package where you hit this on Linux?
