From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Tue, 07 Apr 2020 13:39:55 +0000
Message-ID: <83080.c610392833@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-610392833
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note: I was able to compile `graalvm8` on a recent (less than 1 week old) master several times due to #84354 and #84350

What I observed, because I had swap on zfs zvol deadlocks (known upstream), is that the build process for `graalvm8` using the nix flags `--cores 1 -j 1` still consumes 24GB of memory and takes over an hour on my system. (i7-8550U)
I have no idea about hydra but 24GB memory is a lot, so maybe the OOM-Killer gets involved?
