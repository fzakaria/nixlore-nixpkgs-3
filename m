From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package Tibia 10.38
Date: Sat, 26 Apr 2014 18:00:46 +0000
Message-ID: <2396.c41475856@nixpkgs.nixlore.dev>
In-Reply-To: <2396@nixpkgs.nixlore.dev>
References: <2396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2396#issuecomment-41475856
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged. Also, @Fuuzetsu, I'll note here that while you assert this package is i686 only, I think it should work just fine on x86_64 Linux too - the trick is you need the 32bit system libraries on a 64bit platform.

This can be done by instead using `callPackage_i686` in `all-packages.nix` to wrap it, but I didn't do that. I'll leave it to you if you care, since you're maintaining it.

(Also, I did `s/Fuuzetsu/fuuzetsu`, since maintainer IDs are typically lower-case. Hope you don't mind).
