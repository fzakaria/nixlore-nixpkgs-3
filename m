From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Fri, 02 Oct 2026 17:57:43 +0000
Message-ID: <555219.c5958222882@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5958222882
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261002175743.-fFvKL6elR_uEoqiNW5iWPdiAfDnpK3KvME4SlTvSrE@z>

> I'd prefer staying on the tagged release

Yeah that's fair, and I have gone back to 0.9.29 on mine.

Currently our PRs are almost feature-identical, except for:
- If you're using `clangStdenv` you don't need to make `clang` a build input.
- Being generic on compiler (`build.sh` needs to know whether to use `clang` or `gcc`).
- This does not appear to need pkg-config.
- This PR does not include the other associated utilities (`radlink` and `radbin`).
- The `no_meta=0` argument to `build.sh` is confusing. From reading the code, it either does nothing or sets `no_meta`.
- Setting LD_LIBRARY_PATH seems unnecessary.
- The desktop item does not include a `startupWMClass`.

I can remove my PR once the above are addressed.

I'll also note the lack of a checkPhase, but the torture seems to be failing on my system, so it doesn't really matter yet.
