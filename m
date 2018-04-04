From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: `compose` and `pipe` functions
Date: Wed, 04 Apr 2018 11:22:14 +0000
Message-ID: <38422.c378566644@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422#issuecomment-378566644
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really in favor of this. Expressions like `builtins.foldl' (flip compose) id` are likely to be very slow. Also, the use of such abstractions can make code less readable. For instance, if I see `f (g x)` I know what it does, but if I see `compose f g` I have to look up the definition of `compose` first.
