From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 11:52:13 +0000
Message-ID: <34916.c365244811@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365244811
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst did you build those paths yourself (using nix 1.12/2) or did you fetch them from a cache? You'll need to build yourself to see this.
FWIW xz.bin contains the references, I forget if xz.dev includes that or no.

Don't believe it has anything to do with musl other than we don't rebuild bootstrap tools often and so things like this can sneak in unnoticed. I say this because before filing this PR I tested using nixpkgs master to confirm it wasn't. ... Although it'd be good to see someone else reproduce to be sure it's not dtz-specific :).

------
Thanks for the link to the commit, I thought I remembered this being an issue. Hmm.
