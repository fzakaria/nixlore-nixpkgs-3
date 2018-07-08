From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Sun, 08 Jul 2018 10:47:17 +0000
Message-ID: <42657.c403278981@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#issuecomment-403278981
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Set up a five minute timeout to catch interactive commands without completion script, fail hard on timeout with explanatory message

This is just for getting the output of `--bash-completion-script` though, wouldn't it make more sense to fail after like 1 second? Any program that takes longer than that to finish with such an argument probably doesn't support it. Also why fail hard? Wouldn't this make lots of packages fail because of that? I'd rather have all packages at least try to get bash completion, but ignore it if it's not possible, since bash completion is really secondary. And such a failure really doesn't have a lot of other remedies than just blacklisting that package, which will result in the same as just ignoring such failures.
