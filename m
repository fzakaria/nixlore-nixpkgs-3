From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird + enigmail fails decrypt/encrypt/sign message
Date: Fri, 27 Jan 2017 01:01:28 +0000
Message-ID: <22120.c275562029@nixpkgs.nixlore.dev>
In-Reply-To: <22120@nixpkgs.nixlore.dev>
References: <22120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22120#issuecomment-275562029
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that I use `slim` as graphical login manager. It's the default after installation.

`lsof -c gpg-agent` gives me `/run/user/1000/gnupg/S.gpg-agent` in both cases (login and after kill).

One thing I also noticed is that after killing `gpg-agent` and confirming that no process is running nor started automatically, the moment I select an encrypted or signed message in Thunderbird, I see a password prompt and at this point a new `gpg-agent` is already running.
I don't know if this is a new feature with gnupg2 or some other systemd or otherwise magic.

I though `gpg-agent` was started by systemd but after further inspection it turns out that only `ssh-agent` is actually spawned. I don't know what spawns `gpg-agent` the first time.

I haven't tested it but considering the above, I may be able to workaround the issue by simply killing the agent moments after login.
