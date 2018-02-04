From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sun, 04 Feb 2018 22:14:59 +0000
Message-ID: <34387.c362944667@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362944667
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I totally forgot about that (and didn't consider that `sed -i` probably updates the modified timestamp whether it changes something or not). Yeah thats probably what updates the timestamps. `singular` is patched with a similar `find` and `sage -i` combination, so that explains why @pbogdan gets errors from that.

I'm not sure, but I would guess that `find` lists the files in a deterministic (recursive alphabetic I think) order and then launches an asynchronous `sed` for each one. Then I'd guess hard drive speed makes the difference. I have an SSD in my laptop, which is probably why the `sed` for the tex file finishes before the `sed` of the `dvi`. I guess the hydra drive is probably pretty overloaded and the cpu resources constrained. How about you @pbogdan ?

For a fix I could either put a `grep &&` before the `sed -i` to make sure to only touch relevant files, or go through with just telling `make` to recompile everything with `export MAKEFLAGS="$MAKEFLAGS B"`. I'm not quite sure wich is better. Recompiling everything is probably more stable and cleaner. But it introduces new build dependencies (which should probably be there anyways) and increases build time.
