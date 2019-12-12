From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Thu, 12 Dec 2019 04:28:19 +0000
Message-ID: <75526.r330987844@nixpkgs.nixlore.dev>
In-Reply-To: <75526@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#pullrequestreview-330987844
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `mkl` package is getting quite big at this point.  It might make sense to consider making a split-output derivation with a dev package that has the static libs, headers, and pcfiles, but it looks like your PR only takes it from 1.4G to 1.6G, so I could see that being done in a follow-up.  

We install all the libraries on Darwin, so doing so on Linux as well seems like a good change to me.

CC @markuskowa if you have any opinions.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
