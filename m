From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [nixpkgs-19.09]: neomutt: 20180716 -> 2019-10-25
Date: Sat, 18 Apr 2020 16:34:12 +0000
Message-ID: <85434.c615899920@nixpkgs.nixlore.dev>
In-Reply-To: <85434@nixpkgs.nixlore.dev>
References: <85434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85434#issuecomment-615899920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid of unexpectedly breaking users of the stable release channel by just bumping the version.

Ran myself into an issue where I didn't see the virtual folders anymore until I had migrated to the `named-mailboxes` syntax.

I didn't bisect if this specific issue is caused somewhere between these two versions or elesewhere, but it's a general problem as neomutt has no stable releases.
Users can expect some breakage here when upgrading to a new NixOS release, but I don't really want to break during a stable cycle.

I'd be fine with a backport of the specific commit, but given it's nontrivial, and 20.03 is around the corner (with a version more recent than 2019-10-25), I'd propose just using neomutt from unstable/20.03 in the meantime.
