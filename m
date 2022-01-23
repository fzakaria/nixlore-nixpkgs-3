From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Preserving gpg-agent between user and sudo invocations
Date: Sun, 23 Jan 2022 13:02:12 +0000
Message-ID: <57779.c1019480787@nixpkgs.nixlore.dev>
In-Reply-To: <57779@nixpkgs.nixlore.dev>
References: <57779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57779#issuecomment-1019480787
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It [looks like](https://github.com/gpg/gnupg/blob/25ae80b8eb6e9011049d76440ad7d250c1d02f7c/common/homedir.c#L653-L654) gpg will only look for its sockets in `/run/user/UID` where UID is the real UID it's running as, and fall back to the home dir (`$GNUPGHOME` or `~/.gnupg` by default). Hence gpg running as root won't find `/run/user/0/gnupg/S.gpg-agent` and will start its own agent. I don't think this behaviour has anything to do with NixOS; might be worth opening a bug upstream.

I'm not entirely sure what the point of the `/run/user/UID/gnupg` logic is (https://github.com/gpg/gnupg/commit/aab8a0b05292b0d06e3001a0b289224cb7156dbd), but providing a way to disable that would solve the problem.
