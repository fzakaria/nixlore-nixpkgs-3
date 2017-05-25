From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 19:20:27 +0000
Message-ID: <26094.c304099425@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304099425
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason that this couldn't be `graphical-session.target`? It's not quite how it's supposed to be used, but a) if we ever implement it properly then the things which depend on it will automatically do the right thing, and b) if we have it around then we're more likely to be able to use upstream units.

Also, if you're looking for more test cases, the `arbtt` service should also depend on this rather than `default.target`.
