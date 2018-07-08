From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Sun, 08 Jul 2018 09:44:23 +0000
Message-ID: <42657.c403275701@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#issuecomment-403275701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, others, I have thought about trying all executables but was a bit wary of the side effects. A package might include both a command line tool and an executable that fails in the sandbox, or takes a very long time to complete.

I have already spent too much time debugging silent failures. These kinds of failures are probably rare, so I'd rather require an override to selectively disable this feature, rather than give a one-line cue in an already verbose build log.

To make an opt-out design work without too nasty surprise, it should involve at least

 - Conditioning on `isExecutable` and, depending on what works best, one of
     - Detecting optparse-applicative in the *transitive closure* of dependencies
     - Checking direct dependencies against a list of at least optparse-applicative and optparse-generic
 - Running the executables with `--bash-completion-script` and logging that we're doing so
 - Set up a five minute timeout to catch interactive commands without completion script, fail hard on timeout with explanatory message
 - Fail hard with explanatory error message on failure, including methods to resolve the issue
     - Disable completion script extraction entirely
     - Blacklist an executable
 - Log that we're done with completion script extraction

An intermediate possibility is to require opt-in but not require to list the command line executables. That should give an opportunity to test the logic above that may become the opt-out solution.
