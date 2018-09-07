From: "candeira" <candeira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch (#40748 backport)
Date: Fri, 07 Sep 2018 07:48:03 +0000
Message-ID: <46202.c419353766@nixpkgs.nixlore.dev>
In-Reply-To: <46202@nixpkgs.nixlore.dev>
References: <46202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46202#issuecomment-419353766
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vcunat, thanks for merging. If you don't mind, I'd like to understand something.

>>> I don't expect most people would notice, due to cache.nixos.org
>>> copying path '/nix/store/1d15qk8k5ysb4xc7z4m4d72jh05nji2r-CVE-2014-5461.patch' from 'https://cache.nixos.org'...

Would that be before or after the present patch? Because before, it was being downloaded from an external resource.

The reason for the patch: when I installed Calibre by adding it to my configuration.nix and rebuilding , the rebuild triggered a compilation, which failed early at the lua patch fetch. As you can imagine from the PR, I run vanilla 18.03.

When I then rebuilt the system pointing at my pckgs tree (release18.03 plus the lua patch), the rebuild took approx 32h on my i7 laptop.

So my guess is that the cache situation you point out is post-17f50018c0ca87e196882c0ba4aee68703e3fcf0
