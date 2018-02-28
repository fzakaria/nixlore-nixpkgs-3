From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 16:37:45 +0000
Message-ID: <35906.c369299371@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369299371
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also an option to have `requiredBuildInputs` and `optionalBuildInputs` with the latter filtered through a platform-support check.

Of course, this will bring us really close to a point where we need a single `buildInputs` parameter with a possibility to add attributes `native`, `optional` etc.
