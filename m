From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 22:26:07 +0000
Message-ID: <53878.c465336417@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465336417
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a version bump requires additionally breaking the hash for prefetching to work? (for example, for fetchFromGitHub)?

You mean whether you still need to modify the hash (e.g. `sha256`) attribute passed to `fetchFromGitHub`? If so, no that's not needed. It will default to a probably wrong hash (zeroed hash):
https://github.com/msteen/nix-prefetch/blob/master/lib/prefetcher.nix#L83-L85
https://github.com/msteen/nix-prefetch/blob/master/src/main.sh#L547
