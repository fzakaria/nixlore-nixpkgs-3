From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: update modalias to match cpu type
Date: Sat, 17 Sep 2016 00:56:46 +0000
Message-ID: <18680.c247739285@nixpkgs.nixlore.dev>
In-Reply-To: <18680@nixpkgs.nixlore.dev>
References: <18680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18680#issuecomment-247739285
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that maybe explains why rngd does get started on my laptop.

But fire up the latest public _nixos-16.03.659_ ec2 image and you'll see that no rngd is running. If you check /_proc/cpuinfo_ you'll see (or at least i do on all the instances i've started thus far) that it does have the _rdrand_ instruction set, but systemd has made absolutely no effort to start rngd (eg nothing in the logs, no errors or anything). If you run `systemctl restart rngd` it will take off running, and it reports that it's using the DRNG entropy source. Entropy shows up in /_proc/sys/kernel//random/entropy_avail_, where if you check there before kicking systemctl you'll see much less entropy.

With this patch, systemd does start rngd on startup. That's not to say that this is necessarily the right fix, but it does cause the problem to go away.
