From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 22:20:45 +0000
Message-ID: <49776.c436799104@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436799104
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns out to be more work than though. 
- `colpack` has never been built before on darwin.
- `liblapack` can be removed from shogun. It's not used anymore. Doesn't solve the aarch64 build failure though (?).
- `scalapack`  has never been built successfully on darwin (set `platforms.linux` should be fine here).
