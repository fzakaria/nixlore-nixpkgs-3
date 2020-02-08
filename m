From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Sat, 08 Feb 2020 20:53:15 +0000
Message-ID: <79304.c583775901@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583775901
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had quite a few steps where the first attempt at building failed, but the second one succeeded, I was bisecting manually with this:
```
for run in {1..3}; do echo ">>>> Attempt No. $run"; nix build -f nixos/release.nix tests.installer.simpleUefiSystemdBoot.x86_64-linux; done
```
