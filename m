From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Sat, 23 Jun 2018 13:50:38 +0000
Message-ID: <42407.c399679853@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-399679853
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixUnstable fails on armv7l (muslpi) and aarch64:
* same error building against glibc vs musl
* I guess there's no support for fcontext (boost context asm bits) on these platforms? Or maybe there is but it fails to recognize our triples or something?
* We may be able to build with BOOST_USE_UCONTEXT as a workaround, although that's known slower (and perhaps might have other implications, I'm not sure).  I don't know if there's a good way for these flags to be neatly propagated-- so downstream users automagically use the same flags used to build boost...?
