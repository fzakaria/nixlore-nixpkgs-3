From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dzen2: add the dzen2 application
Date: Thu, 28 Nov 2013 08:40:29 +0000
Message-ID: <1169.c29447261@nixpkgs.nixlore.dev>
In-Reply-To: <1169@nixpkgs.nixlore.dev>
References: <1169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1169#issuecomment-29447261
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed the expression. Looks like it is one of the first I've ever wrote. Certainly, some things could be simpler: config file may be generated with writeText instead of sedding the patch. Still, the hand-written builder seems to be necessary because we have to build and install not only the main directory, but the gadgets directory as well (see https://github.com/grwlf/nixpkgs/commit/5d396d87ce6b6a7a82d190d52fe351963817ca23#diff-4014cccf7f97c40e7a4d27bf3a3c253aR27).
