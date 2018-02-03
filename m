From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 15:40:28 +0000
Message-ID: <34387.c362823557@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362823557
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies if I confuse things further but for some reason I can't build this package locally at all.

Thats very helpful, thanks for testing! At least it shows that its not hydra specific and maybe you can run some tests instead of having to push it to hydra.

> My build had succeeded on tmpfs for /tmp and btrfs for /nix/store.

Same for me.

--

I've compared build logs of my successful build against the hydra one. The failure occurs while building the file `cascmd_en.tex`. The successful build never touches that file -- instead it builds `cascmd_el.tex` (without issues).

So it seems to me like sage / giac somehow detects / guesses the system language (even though my system is set to english and I don't even know what language `el` stands for) and builds different files based on that. Any ideas how the language might leak into the sandbox? @pbogdan, what is your system language? Can you upload your logs from the build where you hit the same error as hydra? Did the error occur while building `cascmd_en.tex`?

**Edit**: Also, I patched the sage build to try to build @dtzWill's test document right before building giac. That failed, so the issue doesn't seem to be xcolor leaking into the sandbox.
