From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Sat, 02 May 2020 06:24:45 +0000
Message-ID: <86376.c622712844@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622712844
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah got it - yeah deleting the file really won't work, go -mod=vendor install fails without it :)

Other than that I've gotten everything except tinygo building (and it's such a terrifying mess, I sort of think it shouldn't use a generic builder).

I've added in the warning mode, so everything should be g2g.
