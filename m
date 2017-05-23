From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python says it cannot find SetupTools
Date: Tue, 23 May 2017 18:49:36 +0000
Message-ID: <25984.c303496159@nixpkgs.nixlore.dev>
In-Reply-To: <25984@nixpkgs.nixlore.dev>
References: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984#issuecomment-303496159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You only get funny errors iff the abi compatible version loads the other version's modules. And that only happens for plugins, not for hardcoded dependencies. (Paths from $NIX_PROFILES must be appended, not prefixed, to python search path.) So for normal apps you can have as different abi as you like, AFAICS.

I'm not arguing that there won't ever be cases where you get a crash, but I think the convenience of loading modules from $NIX_PROFILES may outweigh the occasional problems.

Anyway, a simple compromise is to make this opt-in. I.e. reading $NIX_PROFILES only happens if $NIX_PYTHON_USE_PROFILES is set, or something like that. Then people like me can set that one flag and have working impure envs.
