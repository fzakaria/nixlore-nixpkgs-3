From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 11:39:09 +0000
Message-ID: <19859.c256322508@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256322508
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, then, so there's no bug into llvm... it's normal when we use "-isystem".
This threads explains why: http://stackoverflow.com/questions/37218953/isystem-on-a-system-include-directory-causes-errors
So, I tested replacing `-isystem` by `-I` into $NIX_CXXSTDLIB_COMPILE, and guess what... boost compiles like a charm...
