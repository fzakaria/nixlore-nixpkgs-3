From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Sat, 03 Oct 2026 09:20:47 +0000
Message-ID: <555219.c5967689479@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5967689479
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003092047.ef-6nMG7uinv2Ii7mCp0Qix9tT1U9EuYtlThvSr2_mQ@z>

> Being generic on compiler (build.sh needs to know whether to use clang or gcc).

Not quite sure what you mean by this, as it clearly uses "clang" in the invocation of build.sh, I haven't been able to get this compiled with gcc at all so far, hence the hard requirement on clang ( which is also the default compiler: https://github.com/EpicGames/raddebugger/blob/master/build.sh#L48 )

If we get gcc to build we can add this then ig

> The no_meta=0 argument to build.sh is confusing. From reading the code, it either does nothing or sets no_meta.

Yeah this is no longer necessary

> This PR does not include the other associated utilities (radlink and radbin).

radbin was available via `raddbg --bin` and I was contemplating on whatever radlink should be a standalone thing instead or not, but maybe you're right and this should be included

The other points where also very valid, thank you!

I've also added you as a maintainer
