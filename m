From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: distcc
Date: Sat, 23 May 2020 19:57:41 +0000
Message-ID: <42604.c633128167@nixpkgs.nixlore.dev>
In-Reply-To: <42604@nixpkgs.nixlore.dev>
References: <42604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42604#issuecomment-633128167
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate a bit more? Are you thinking of running a `distccd`? Or do you want to enable distcc as a client by default? In the first case you can easily define a systemd-service in nix, but across untrusted networks, you should run `distcc` over ssh (which does not need a permanently running daemon).
For a client, you can easily set up `distcc` in a shell.nix. Also have a look at `distccStdenv` and `distccWrapper`.
