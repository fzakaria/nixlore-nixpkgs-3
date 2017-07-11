From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 11 Jul 2017 19:33:29 +0000
Message-ID: <25980.c314548387@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-314548387
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyarly Thanks for the efforts!

I don't want to impede progress; however, I think the present state of the ruby/bundler stuff in Nixpkgs is plenty tricky (and I say that as the principal author), and I think some tweaks could be made to the PR to stave off further trickiness.

Here are the things that I find most excellent:

* A way to choose which executables to provide binstubs for (e.g. one can opt out of polluting one's $PATH with `rake` and such)
* A way to filter by the Gemfile groups
* Filtering by Ruby platform

Some of my concerns:

* There's a new `bundlerApp` abstraction, but I don't readily see why `bundlerEnv` itself couldn't be extended to support e.g. the `exes` argument (or any other new features).
* I find the new file and function indirection to be a little hard to follow. I know that's subjective, but I think a certain level of clarity is important to secure future contributions. I can provide more objective direction in this regard if desired.
* The TAP stuff could be the start of something great, but it appears that it's not ready, and is a little distracting at the moment. Probably best to factor out as a separate PR, no?
* As of now, this PR clocks in at +835 −131. That's a pretty sizable diff for what's added -- though you shouldn't take that as a slight against what this PR accomplishes, of course! I just think we can achieve a better cost:benefit ratio.

If we can address those few concerns, I'd love to get this merged in. I understand that, if we don't share the same aesthetic, it might be a bit bothersome to play "guess what would please @cstrahan", so if it's alright with you, I think I'll try to make the changes that I'd like and run them by you (hopefully over the next day or two). Alternatively, if you'd like to take a stab at this, I can make myself available here or on IRC.
