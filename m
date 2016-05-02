From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Mon, 02 May 2016 20:31:33 +0000
Message-ID: <14991.c216353987@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-216353987
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two ways forward:
- Increase the service timeout. (The NixOS test even sets the service startup timeout to 6 min.)
- Let the service enter "started" state earlier. Just wait until it responds to HTTP requests, don't wait until it reports that it's _fully_ up (idle).

I ran the NixOS test for Jenkins (`cd nixos/tests/ && nix-build jenkins.nix`) and found that the time between "Started Download metadata" and "Jenkins is fully up and running" is about 1 second. But the service isn't in "started" state until about 30 seconds later. Overall, it took about one minute on my system from systemd started jenkins until it actually became "started".
