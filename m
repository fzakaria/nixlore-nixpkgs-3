From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certificates do not work inside Docker image inside nix-shell
Date: Thu, 29 Nov 2018 18:50:14 +0000
Message-ID: <48211.c442948991@nixpkgs.nixlore.dev>
In-Reply-To: <48211@nixpkgs.nixlore.dev>
References: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211#issuecomment-442948991
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you might like to know that I just had this same problem.  I spent a day and a half spent fixing things that didn't address the real problem I was having, and just now finally noticed a message buried in CI output that curl didn't have local certificates.  I was also running `nix-shell --pure` on an `lnl7/nix` (ie, nixos-like) container.

Thank you for prompting me to look into this a month ago and write up an explanation, and thank you github for having an interface to easily find closed issues that mentioned me.
