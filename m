From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 12 Jul 2014 17:48:31 +0000
Message-ID: <2821.c48819043@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-48819043
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils I change ntp=3 to ntp=4; mutableUsers=false does a blind&dumb overwrite of /etc/passwd; now my system is broken because ntp can't write to `/var/lib/ntp`. That is why mutableUsers=false is broken - it will very easily break my system.

According to Lennart, he supports three configurations (s/usr/nix/ for this discussion):
1) All of /etc, /var, and /home are on a tmpfs, while /nix is persistent
2) /nix and /etc are persistent, /var and /home are on tmpfs
3) All of /nix, /etc, /var, /home are persistent

I am not certain which one your system is closest to; if it is (1), then this change should not matter, if it is (2) or (3), then you will need to use a real filesystem for /etc.

@lethalman Systemd-sysusers has more features and error-checking than the current shell script.
