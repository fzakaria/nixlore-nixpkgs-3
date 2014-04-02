From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Wed, 02 Apr 2014 13:26:58 +0000
Message-ID: <1840.c39329408@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39329408
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I'm not opposed to grsecurity, but it's a major cross-cutting change. Like (say) cross-compilation support, it impacts a lot of packages, and it makes it harder to update packages (for instance, if a package does pax-marking but I'm not running grsecurity, I basically cannot test whether my upgrade doesn't break anything). So the decision on whether to add grsecurity support is a major one that should not be conflated with the glibc 2.19 upgrade.

No objection to the other changes since they're pretty localized. Can we cherry-pick those in the Nixpkgs/glibc-2.19 branch and then merge?
