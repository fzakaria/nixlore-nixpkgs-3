From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 18 Oct 2017 16:46:52 +0000
Message-ID: <18995.c337654127@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-337654127
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got bitten at work by this again today, i.e. a debug build at -O0 silently got changed into -O2. This really needs to be fixed since this issue has been a blocker for the last two releases.

How about this: cc-wrapper adds -O2 only if it hasn't seen a preceding -O flag. If it has seen -O<n> where n >= 2, it does nothing.If is has seen -O0 or -O1, it should fail with an error message like:
```
cc-wrapper: Hardening is incompatible with -O0. Set hardeningDisable = ["bla"] to disable hardening.
```
This way hardening can be enabled by default, but we don't get silent optimization with `-O0`.

(What about `-Os`?)
