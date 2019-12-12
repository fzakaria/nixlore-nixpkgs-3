From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.numpy: consistent mklSupport attribute
Date: Thu, 12 Dec 2019 04:41:47 +0000
Message-ID: <74894.c564846778@nixpkgs.nixlore.dev>
In-Reply-To: <74894@nixpkgs.nixlore.dev>
References: <74894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74894#issuecomment-564846778
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If another blas implementation were to pop up, I'd probably prefer renaming this field everywhere to `blasProvider` and switching on it.  I considered doing so now and am happy to change it if you think it's best; was not sure if it'd be over-generalizing to say `blasProvider = <package>` when really we mean "do what you normally do" vs. "use MKL for BLAS/LAPACK/etc.".
