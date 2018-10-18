From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Thu, 18 Oct 2018 12:58:49 +0000
Message-ID: <32422.c430998496@nixpkgs.nixlore.dev>
In-Reply-To: <32422@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#issuecomment-430998496
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other useful bits in the top of the evaluation — `options` can be used for generating docs or otherwise obtaining info about nixos options for instance.

Also, `nixos { nixpkgs.overlays = [(self: super: {foo = "hello";})];}` doesn't behave as one might expect because of the fixpoint elimination (which can of course also be advantageous as you mentioned). Any idea how that might be avoided, even if it's just a way of throwing an error if `nixpkgs.overlays` is defined?

And finally, I can't take credit for the rescue_boot module, it's all @cleverca22 's work :)
