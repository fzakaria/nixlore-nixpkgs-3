From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 13:20:41 +0000
Message-ID: <27609.c318050840@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-318050840
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've tested the version in https://github.com/orivej/nixpkgs/commit/7385c67b0cb0afa38228776e6ec6179af7b0f92c

The `.so` finding is now fast.

There's a remaining ~0.3s overhead in the `while [ $n -lt ${#allParams[*]} ]; do` loop block, that would be nice to get rid of, but at least it seems to be all-linear now, so thanks a lot!
