From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 13:24:58 +0000
Message-ID: <73505.c554745411@nixpkgs.nixlore.dev>
In-Reply-To: <73505@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#issuecomment-554745411
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC, there were some problems with useNetworkd in nixos vm tests, due to some assumptions in the testing infrastructure.

I did spend an unreasonable amount of time battling with the per-VLAN networks that the test infrastructure adds by default, but eventually found the solution of picking a lexiographically smaller unit file name, which:
* works, by allowing me to override the default networks
* is documented in the test
* is small/simple enough to not impose a large maintenance burden.
