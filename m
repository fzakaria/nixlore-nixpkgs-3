From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: disable mpers (multiple personality) support on aarch64 to fix
Date: Wed, 21 Feb 2018 15:10:46 +0000
Message-ID: <35236.c367357410@nixpkgs.nixlore.dev>
In-Reply-To: <35236@nixpkgs.nixlore.dev>
References: <35236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35236#issuecomment-367357410
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I follow, but are you saying you'll take things from here? :)

Yep. :)

I googled around a bit and basically I think it's an upstream bug that the build fails fatally (by default)  when it finds out that `-m32` doesn't work on AArch64, given that GCC doesn't support such a flag there (and I expect they never will). So I hope this can be removed one day in a further upstream release.

I did do `s/=no/=check/` 
 to make it a bit more futureproof (i.e. in case strace grows support for `-milp32` on AArch64 one day, we don't want to unconditionally disable it): https://github.com/NixOS/nixpkgs/commit/8989a6b0f750931641e7fb0f0bc47cc7af1d3a4a
