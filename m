From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Thu, 24 Sep 2015 10:20:57 +0000
Message-ID: <10036.c142882911@nixpkgs.nixlore.dev>
In-Reply-To: <10036@nixpkgs.nixlore.dev>
References: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036#issuecomment-142882911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that can happen when we use generator tools (even elsewhere): the stuff is only truly needed during (re-)build time. It isn't clear to me whether we should force such stuff into the closure of systems.

Maybe make it an option and hand-pick some packages into it (for the manual at least)?

`man nix.conf` indicates some general ability to make GC keep build-time dependencies, but not a full one IMO, and typically people do not to keep all build-time dependencies anyway.
