From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Tue, 26 May 2020 15:39:40 +0000
Message-ID: <77362.c634104631@nixpkgs.nixlore.dev>
In-Reply-To: <77362@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#issuecomment-634104631
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess I went through that pain anyway :D

I found a why to create a fake TTY thanks to [this SO answer](https://stackoverflow.com/questions/32910661/pretend-to-be-a-tty-in-bash-for-any-command).

Adding `utillinuxMinimal` to the `checkInputs` and replacing the last test command to `script -qfec "cargo test --workspace"` makes all tests pass (linking included)! \o/

Now that we have that, I'm not sure we should disable tests, IMHO. I think that if an update with failing ui tests were to happen, we should deal with it then, but I'm definitely up for discussions about that.
