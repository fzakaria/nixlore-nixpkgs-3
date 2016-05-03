From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Tue, 03 May 2016 13:07:03 +0000
Message-ID: <14991.c216520768@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-216520768
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.5 min timeout is systemd default value, I think. You can override it in your configuration.nix file like the NixOS test does (ref. https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/jenkins.nix): 

`systemd.services.jenkins.serviceConfig.TimeoutStartSec = "6min";`

I guess I agree that it's bad to have different value for tests and non-tests, but on the other hand, the test farm is generally overloaded and things take a lot longer time on it than typical user systems (in my experience). My 3.5+ years old Intel Core i5 PC managed to start the Jenkins service in the NixOS VM tests in just under a minute (not comfortably within limits, but worked).

Pinging @roconnor (Jenkins module author) for opinion on whether to extend timeout or to say that Jenkins is "started" as soon as it responds to HTTP requests, instead of waiting until it is idle (AFAICT).
