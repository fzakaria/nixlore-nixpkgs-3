From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sun, 31 Dec 2017 00:48:14 +0000
Message-ID: <33148.c354578023@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354578023
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thanks for clearing that up. I'm slowly but surely getting a better hang of this. Wasn't too aware that Nix only guaranteed "buildability" across setups and not "runability".

Also, when I run something in `nix-shell --pure`, I'm basically somewhat decoupling my system's weird quircks from that newly spawned "pure shell", that "pure shell" should produce the same behavior for anyone given similar inputs, right? Doesn't that constitute a runtime environment and shouldn't that therefore be able to provide us some confidence about our abilities to "run" something in that environment without any issues?

Perhaps there is something in the way in which I called `wrapProgram` or `buildFHSUserEnv` that could be a problem? I was wondering if adding `glibc` to the libs list and or changing the versions of the `glib` and `glibc` packages in that very same list resolves the issue. Doesn't make a damn bit of difference for me, but then again I don't have an environment that reproduces this issue for me to be able to tell the difference. Read something about glibc, an `LD_LIBRARY_PATH` env var and/or possibly incompatible libs version-wise after a preliminary online search [1](https://superuser.com/questions/394730/changing-the-version-of-ld-linux-x86-64-so-2-in-rhel5-7) [2](https://www.linuxquestions.org/questions/red-hat-31/libc-so-6-relocation-error-836951/) [3](https://unix.stackexchange.com/questions/367597/almost-no-commands-working-relocation-error-symbol-getrlimit-version-glibc) hence that train of thought.
