From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Thu, 23 Feb 2023 08:30:28 +0000
Message-ID: <23323.c1441370359@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-1441370359
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not actually asking for a password; systemd apparently always start that second process and it's not waiting for it.

As said in the other issue linked above, run `systemctl list-jobs` and look for what could be running -- something's just not starting properly (or ^C also probably prints what), and that's what needs fixing for you.

Well, I agree some sort of timeout might also make sense, nothing done on switch should take more than a few minutes.. But I also have veeeery slow servers so I bet that'll bite me at some point.
