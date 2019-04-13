From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation on Docker image (derived from ubuntu:18.04) does not set NIX_PATH
Date: Sat, 13 Apr 2019 17:26:12 +0000
Message-ID: <59370.c482846029@nixpkgs.nixlore.dev>
In-Reply-To: <59370@nixpkgs.nixlore.dev>
References: <59370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59370#issuecomment-482846029
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to source:
```shell
. nix-profile
```
At least.

See:
https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in

So much for Docker.

I covered some of Docker issues in https://youtu.be/hhgrCV_r7YE?t=7162.

It is a Nix installer thing, I'd had supported it, covered all these reports, if my PR of new installer was merged https://github.com/NixOS/nix/pull/1565, I informed and met with people that I am doing the installer, they anyway not merged my work and created a couple of installers more, now there are number of installers inside, and by that blocked the merge and my work and my support pretty much.

I've made a report and even made a terraform testing setup (https://github.com/Anton-Latukha/nix-tests-terraform) to show that that installer works in 8 completely different Linux distributions in container restricted environment.
