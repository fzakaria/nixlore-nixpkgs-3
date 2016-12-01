From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl and picolisp updates and improvements
Date: Thu, 01 Dec 2016 09:31:25 +0000
Message-ID: <20809.c264123882@nixpkgs.nixlore.dev>
In-Reply-To: <20809@nixpkgs.nixlore.dev>
References: <20809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20809#issuecomment-264123882
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> And `file:///dev/null` wasn't good enough?
>Could you please clarify what do you mean?

Well, I am not sure even the original committer can remember the intent
now. If there was an obviously non-working URL, the intent would be 
clear, a comment would work too, but we are unlucky here.

>> Well, SBCL does claim support for Solaris on x86, amd64 and SPARC.
>That is not my question.  My question is: is nixpkgs sbcl supposed to work on sbcl just by using the same config as x86_64-linux?  Did it ever worked?  My understanding is no.

Good question — Hydra seems to have no Solaris/IllumOS builders, so the
only ways to find out are to spin an IllumOS VM or to hope that some
Solaris user says something…

In general, I wouldn't be surprised if SBCL worked somehow with our
Linux-centric options used as-is on Solaris.

And the recent MacOS X-related discussion of over-cautious platform
specification shows that it is not clear in which direction it is better
to err (that's why I advised inaction originally).
