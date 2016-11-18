From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Fri, 18 Nov 2016 19:53:20 +0000
Message-ID: <20494.c261626035@nixpkgs.nixlore.dev>
In-Reply-To: <20494@nixpkgs.nixlore.dev>
References: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494#issuecomment-261626035
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, if it causes problems I think it would be okay to revert. Can you explain why adding libraries to the DYLD_LIBRARY_PATH causes the problem? 

Also the patch does make it possible to build libraries like Z3, but to run them you have to add somthing like this to your path:

export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:/nix/store/09397r5xi2ynv2hmqy062frjj4bqmwl8-z3-4.4.1/lib

That has been my work around to #16357.
