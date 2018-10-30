From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Tue, 30 Oct 2018 18:49:42 +0000
Message-ID: <49475.c434424860@nixpkgs.nixlore.dev>
In-Reply-To: <49475@nixpkgs.nixlore.dev>
References: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434424860
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Goes back before 18.09 branch
* `clangStdenv` and `llvm` work -- as does `llvmPackages{,_N}.{llvm,stdenv,libcxx}`
* `llvmPackages*.tools` does not

Hmm this may be known and possibly mentioned but I forgot...?  If nothing else it'd be good to improve this error so it's clearer to new folk or those who forget things ;).

--------

git bisect says 6e7e22da70850e18d7949b95b215c011b9afda70 is "first bad commit", FWIW.
