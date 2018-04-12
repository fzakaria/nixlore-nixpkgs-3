From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:51:56 +0000
Message-ID: <38860.c380873036@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860#issuecomment-380873036
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main point of unixtools is to just provide Unix-standardized tools that should be available in every Unixy platform. Mostly, I want to get rid of all of the ```if stdenv.isDarwin then darwin.x else utillinux``` stuff.

Right now, everything in Linux should stay the same. "utillinux", "nettools", and "procps" will have all of the binaries they have always had (in Linux at least- Darwin uses unixtools versions) . Eventually I want to break some of these scripts, but the initial PR was just to provide the above. I was probably too quick in adding modprobe. I didn't realize that Linux was the only system that had it.
