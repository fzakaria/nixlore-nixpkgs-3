From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Tue, 25 Oct 2016 13:57:48 +0000
Message-ID: <16672.c256042077@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672#issuecomment-256042077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any downsides?

Not that I can think of. I would prefer if there weren't any wrappers at all, but that would mean copying the contents of `bin` to the new env.

After some more thinking about this issue, I think `PYTHONPATH` isn't too bad either. The problem was just that we used `prefix` instead of `set`. However, if we use `set`, we break some other stuff, like the `checkPhase`. In https://github.com/NixOS/nixpkgs/pull/17749 I wrote that using `set` would break `ipython`, however, `ipython` would still be usable when creating an environment. Furthermore, and this is I think key to not using `set PYTHONPATH`, is that `PYTHONPATH` is an environment variable you might want to modify outside of Nix to add impure modules for whatever reason.

> What can we do about the missing multiple output support? Any new ideas?

What do you mean with missing? Why do we need multiple outputs?

Are there any specific issues you're facing with the current implementation? That is, what Nixpkgs now uses.
