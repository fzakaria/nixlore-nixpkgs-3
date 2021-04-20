From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Tue, 20 Apr 2021 17:09:11 +0000
Message-ID: <77290.c823453115@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-823453115
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it seemed to be resolved after all the fixes got in + I removed kwalletd from my nix-env (accidentally installed it using that...). But I'm running unstable, so not much pointers otherwise, sadly :(.

Using `journalctl -xe` can at least help figuring out if the issue is the same -- so some like `kwalletd5 dumped core`.

If the issue is indeed the same, I can reopen this to further triage this.

It would be nice if kwalletd would exit with an error instead of dumping core in this case (too much env vars). I vaguely remember that that might be possible, but not 100% sure about that anymore (and I don't know how easy one could test that). Then at least it would be easier to debug the issue.
