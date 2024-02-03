From: "Mastermjr" <Mastermjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Sat, 03 Feb 2024 16:09:49 +0000
Message-ID: <39118.c1925369528@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-1925369528
X-GitHub-Login: Mastermjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this today going from 23.05 -> 23.11 over ssh, 
In the future, I'm going to try: 
```
systemd-run -t --wait /run/current-system/sw/bin/nixos-rebuild"
```
in a tmux session and that way the command runs on the server, which should hopefully prevent this issue. 
I'll report back if it does not
