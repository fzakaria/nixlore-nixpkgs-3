From: "mstrm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: Use soundtouch
Date: Thu, 01 Oct 2015 21:02:37 +0000
Message-ID: <10142.c144847327@nixpkgs.nixlore.dev>
In-Reply-To: <10142@nixpkgs.nixlore.dev>
References: <10142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10142#issuecomment-144847327
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that feature "change pitch", and "change tempo" gets added by this commit. For me those are not available on linux without soundtouch.

It is interesting that it refuses to build on you computer. The way I thought nixos worked, is that if you have the same currentSystem and the same checkout (commit) of nixpkgs on two computers, then you are guaranted that the build either works on both of them or fails on both of them (unless the builder does something crazy like fail on a certain time).

If you have the time you could checkout this commit in nixpkgs (you dont have to upgrade your computer), and run nix-build <path to nixpkgs> -A audacity (on the computer that failed). The exact currentSystem for me is "x86_64-linux", which should be the same for you.

However travis also fails so maybe something is wrong.
