From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Fri, 05 Jul 2019 07:53:32 +0000
Message-ID: <64238.c508667367@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-508667367
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me recap:

1. Everybody agrees that the current situation is not ideal due to quoting possibly breaking
2. The current code will also happily create a symlink to an executable that doesn't exist
3. The proposed PR doesn't cut it as we blur the lines between bash and nix by writing bash globs in nix
4. Instead of changing the functionality of ```exes```, introduce a new one.

I'll address points 2 to 4 and resubmit.
