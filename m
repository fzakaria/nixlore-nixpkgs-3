From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Sun, 16 Mar 2014 22:16:59 +0000
Message-ID: <1875.c37773160@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-37773160
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments as of the current state:
- I'm not sure about the sysctl changes, I would like if somebody more experienced could take a look at them... (but I'm not sure who).
- In patches.nix, instead of duplicating the revision inside both the url and the revision attribute, it would be better to use ${revision} as part of the url string, so that they both always match. In fact, in your patch they are mismatched already... :-)
- I would still like if RANDSTRUCT would not be explicitly enabled or disabled by default in NixOS, i.e., I would prefer if we simply do not define it in the kernel configuration unless the user explicitly set a value (or if VirtualBox is enabled). We could just set the default to null, for example.
  I view this option as different from the other ones, because for the other ones that you defined, users should know relatively well what they should be set to (e.g. RBAC vs no RBAC), while for RANDSTRUCT it's not always clear what it should be set to (as it may have performance implications...). Also, since the implementation may change, it just seems safer to let upstream determine the default...

Apart from these issues, I would be OK with getting it merged, even if your TODO items are not all fixed yet.
