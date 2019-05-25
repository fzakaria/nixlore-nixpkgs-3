From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.bjoern: 2.2.3 -> 3.0.0
Date: Sat, 25 May 2019 12:43:05 +0000
Message-ID: <61887.c495915629@nixpkgs.nixlore.dev>
In-Reply-To: <61887@nixpkgs.nixlore.dev>
References: <61887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61887#issuecomment-495915629
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that the `test_wsgi_compliance.py` test actually _fails_ for python 2.7, it's just it swallows the exception in favour of just printing `Test failed` or `Test successful`, always returning a zero exit status.

I guess the thing to do for it is grep the output for `.*fail.*`.

(it also appears to have been failing on 2.2.3 with nobody noticing)
