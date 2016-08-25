From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Thu, 25 Aug 2016 17:32:38 +0000
Message-ID: <17886.c242474327@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-242474327
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think cmakeFlags should be a list, not a set. A set feels like wrong abstraction to me: a command-line interface is a _list_ of arguments, not a set. (How to specify "foo -v -v" (double verbose) if args is a set?). Just my opinion.
