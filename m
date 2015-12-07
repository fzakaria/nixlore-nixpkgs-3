From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Mon, 07 Dec 2015 20:40:50 +0000
Message-ID: <11079.c162654945@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-162654945
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon  the idea was that when jackd is starting it would set up the symlinks required for all jack-clients...  while that's a great idea in general, it's not feasible to do that with jack: 
- because jackd does not run as root (and hence can't create symlinks system-wide)
- because jack-clients can start jackd. (the server is not always the first)
