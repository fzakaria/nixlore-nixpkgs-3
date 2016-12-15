From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Thu, 15 Dec 2016 00:52:30 +0000
Message-ID: <21163.c267203992@nixpkgs.nixlore.dev>
In-Reply-To: <21163@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#issuecomment-267203992
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I have the information in my head:

Just to make sure this is intentional/known, the GHC build process on the way to 8.0.x goes:
 7.4.2-binary -> 7.8.4 -> 7.10.3 -> 8.0.1
(Where "a -> b" means "a is used to build b")
(bummer parallel building has to be disabled, haha)

Additionally, I'll note that I left 7.8.4 and 7.10.3 alone pax-wise since their usage to build the next stage seems to not be problematic, and I figured I'd let someone who at least encounters a problem propose weakening protections for those.... but as a result the versions that are pax-friendly and those that aren't is somewhat arbitrary.  This isn't really that big of a change from the current situation where 7.6.3 is the only one given needed PaX touchups.
