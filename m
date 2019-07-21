From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 14:32:13 +0000
Message-ID: <47764.r264539498@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#pullrequestreview-264539498
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice works, I'm liking the docs for this!

However you haven't addressed what I mentioned in https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-477968630. In particular I still don't think it's a good idea to support file types other than `symbols`. Those won't be used by anybody (or do you know anybody that does?), so it's essentially dead code that only bloats the module and option listing. If you insist on keeping those then sure, but I'd prefer to not have them included.
