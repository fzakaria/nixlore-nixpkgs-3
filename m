From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Fri, 10 Aug 2018 05:42:21 +0000
Message-ID: <39986.c411981276@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-411981276
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a large impact on darwin builds, similar to a gcc upgrade for the linux side. There's no fundamental problem but it needs more rigorous testing compared to other changes.

1. Make sure stdenv bootstrapping still works, I cleaned some stuff up recently so that might be simpler now.
2. Build a full darwin eval on hydra to get a sense of the amount of newly broken packages, I've used my wip jobset for this in the past.
