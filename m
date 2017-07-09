From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pbkbfd: Use getdelim instead of fgets
Date: Sun, 09 Jul 2017 21:32:19 +0000
Message-ID: <27258.c313963652@nixpkgs.nixlore.dev>
In-Reply-To: <27258@nixpkgs.nixlore.dev>
References: <27258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27258#issuecomment-313963652
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Calrama What is the issue at hand according to you?

The issue is that (as written above) the `fgets`+`strlen` pair should be replaced by `getdelim` iff. it's worth for this project to keep the functionality provided by the semantic block it belongs to. That's not for me to decide, since I don't use it anymore.

> I can imagine that technically and even mathematically there is no problem, but the thing is, I don't even want to read an explanation [...]

Again, your prerogative, but not relevant to the issue at hand.

> Consider that someone wants to call this code from another context and then the whole analysis needs to be done again

That is always the case if one reuses a piece of code in another context.
This is not new.

> (and typically is never done and it results in a bug).

That's a mistake of the person reusing C code for another purpose without doing the proper analysis.

> Also note that you haven't even documented a valid input specification.

Of course not, it's an internal component, not part of a public interface.

> Really, your code is just a disaster waiting to happen and you apparently need to have this explained multiple times before you get it, and perhaps you will never get it.

The code will result in disaster when someone abuses an internal component for a different purpose without analysing whether its applicable.
Your continued ad hominem attacks (after providing an incomplete bug report) remain irrelevant.

> There are more issues with your code, btw. For example, you make implementation choices when applying an algorithm that are not referenced to scientific literature or with any other kind of justification.

That would only be an issue if the derived key was used for something other than decryption of preexisting encryption.

> In short, I would consider this code written by someone who can instruct a computer what to do, but just lacks the wisdom to tell the computer the right things to do.

As I have pointed out before, your personal attacks serve no purpose with regards to this issue.
