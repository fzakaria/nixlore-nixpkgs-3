From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 18:20:12 +0000
Message-ID: <38941.c381349314@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381349314
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I made the mistake of thinking that the usual array indexing syntax would suffice, but that only applies when you’re doing something like parameter expansion (I.e. `$foo[bar]` or `${foo[bar]}`. The `unset` command expects a variable name, and since we already know that name statically, use something of the form `unset foo[bar]`, but then `foo[bar]` in this context, just as any other, would be treated as a glob matching any of foob, fooa, or foor. Without those files present and assuming `nullglob` Isn’t set, `foo[bar]` expands to itself, which `unset` then takes and does the expected thing. Otherwise `foo[bar]` is a null expansion.

The takeaway is that if you’re using arrays with `unset`, you should *always* quote the argument -if your code works without quoting, it just means you’re getting lucky (with respect to both the contents of the working dir, and the present setting of `nullglob`). And, since it doesn’t hurt anything, it makes sense to always quote the argument as a policy, so that you get the expected results out of habit.

Thanks for catching this, @pbogdan. I’ll let any remaining borg runs complete, give @Ericson2314 a chance to indicate if he wants to look at it in the next couple hours, and then merge.

Sources: http://mywiki.wooledge.org/glob#nullglob
