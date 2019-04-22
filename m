From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.cryptography: 2.5 -> 2.6.1
Date: Mon, 22 Apr 2019 10:23:35 +0000
Message-ID: <56690.c485385766@nixpkgs.nixlore.dev>
In-Reply-To: <56690@nixpkgs.nixlore.dev>
References: <56690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56690#issuecomment-485385766
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu @dtzWill I would prefer to change the OpenSSL version in another PR, optimally in #22357, to avoid the risk of breaking too many things at once and test it more extensively.

This PR is open for way too long now and should be pretty safe to merge (I'm not aware of any problems due to past updates of `cryptography` - apart from a few warning messages).
I'll run a few rebuilds and merge this if there aren't any problems (though I am not sure how useful that actually is as most failures would probably occur at runtime - apart from failures due to pinned versions, but that wasn't a problem in the past and shouldn't have changed).
