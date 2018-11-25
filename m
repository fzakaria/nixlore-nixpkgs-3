From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Sun, 25 Nov 2018 15:56:45 +0000
Message-ID: <48911.c441450784@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-441450784
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden I had another look at this last night and I can confirm that my previous report was premature and unfortunately a false-positive, I'm sorry for that. After having a look at the sources it seems as this meta option is only used by [Hydra to determine build timeouts in jobsets](https://github.com/NixOS/hydra/blob/879333fd3ce481460fda74a19e26d5e16ff008f8/src/hydra-eval-jobs/hydra-eval-jobs.cc#L123).

It's most likely that my local build from the 16th November passed due to a low load on my machine. Yesterday I partly got passing builds locally, but I managed to reliably reproduce the build failures by running `nix-shell -p stress --run "stress -c 2"` (I have an Intel Core i5-7200U processor and 8GB RAM).

In case this is helpful for anybody, [I ran the build with `strace -f` yesterday](https://gist.github.com/Ma27/d4c655ad7014b7807a7f2efc7b1d2792). From what I can tell it simply read the output of the installer script and redirected it to `stderr`. It's likely that some heuristics internally abort the build in case of builds on machines with elevated resource consumption, but I couldn't find anything helpful in the `strace` logs.

I'm truly sorry, but I'm afraid that this issue exceeds my knowledge about how Nix works internally. For now I'm pinging @cillianderoiste, @gilligan and @cko as they're listed as NodeJS maintainers. Do you folks have an idea what might go wrong here?

Of course I'll read the notifications about this thread and try to help, but I could use some support of people with more experience about Nix and/or NodeJS internals :)
