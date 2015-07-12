From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearly all tests: added meta section
Date: Sun, 12 Jul 2015 10:34:59 +0000
Message-ID: <8163.c120706763@nixpkgs.nixlore.dev>
In-Reply-To: <8163@nixpkgs.nixlore.dev>
References: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163#issuecomment-120706763
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, that should be it!

@aszlig, @lethalman:
could you please review this PR once more. i've tested this PR with:

<pre>
 nix-instantiate --eval release.nix -A tests.kde4.x86_64-linux.meta.maintainers
 nix-instantiate --eval release.nix -A tests.installer.lvm.x86_64-linux.meta.maintainers
 nix-instantiate --eval release.nix -A tests.networking.networkd.bond.x86_64-linux.meta
 nix-instantiate --eval release.nix -A tests.networking.scripted.bond.x86_64-linux.meta.maintainers
</pre>
