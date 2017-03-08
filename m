From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding python wrapper paths is painful/impossible
Date: Wed, 08 Mar 2017 14:38:23 +0000
Message-ID: <23639.c285057637@nixpkgs.nixlore.dev>
In-Reply-To: <23639@nixpkgs.nixlore.dev>
References: <23639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23639#issuecomment-285057637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I poked around and found that wrapping python derivations isn't optional, in here. Furthermore, there are two levels of path injection: there's a python script that uses functools.reduce to inject the python library dependency paths into the search path in a python shim, and then the result of that still gets wrapped with wrapProgram.

Those exist for Python applications. I'm not a fan of it, and would like to get rid of it. It's actually pretty simple; remove the wrapper scripts, and add a derivation that wraps the unwrapped package. That will allow you to use different packages during runtime.

I've been noticing this is a recurring issue, not just for Python in Nixpkgs, but also with other languages or frameworks in Nixpkgs. I think we need to think about a better, more generic way, to defer wrapping.
