From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: z3: not installing z3_algebraic.h and other headers
Date: Fri, 20 Feb 2015 10:41:34 +0000
Message-ID: <6139.c75219029@nixpkgs.nixlore.dev>
In-Reply-To: <6139@nixpkgs.nixlore.dev>
References: <6139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6139#issuecomment-75219029
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to install libz3 and compile the Haskell z3 package with it. My changes are in this commit: michalpalka/nixpkgs@24ab87886c3c6098c06c8d570c8dac75a4871f4f . I needed to use fixDarwinDylibNames to be able to link against libz3 on OS X (I only tested this on OS X by the way). Note that this patch is based on me making educated guesses, and should be reviewed by somebody competent in nix/nixpkgs.
