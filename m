From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: 0.6.2 -> 0.6.4
Date: Tue, 15 Oct 2019 18:00:12 +0000
Message-ID: <54213.c542333585@nixpkgs.nixlore.dev>
In-Reply-To: <54213@nixpkgs.nixlore.dev>
References: <54213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54213#issuecomment-542333585
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose another option would be to 
6. Split libupnp, leaving pkgs/development/libraries/pupnp/default.nix to march forward normally but add pkgs/development/libraries/pupnp/pupnp-1.6.nix that's locked to the 1.6.x branch so retroshare can still use it until retroshare 0.6.6 is released.  It looks like the pupnp 1.6 -> 1.8 version bump was initially reverted over compatibility concerns in 0a92fb93155f0b9fa5e95157dc0b8e96a0c4d118 before later being auto-updated again in ce0f4a1b9383667ad6ac6c2b61a435e0bf650892.

Any thoughts from retroshare maintainer @domenkozar or pupnp compatibility champion @Mic92 ?
