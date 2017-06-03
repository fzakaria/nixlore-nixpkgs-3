From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sat, 03 Jun 2017 17:01:30 +0000
Message-ID: <26345.c305987860@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-305987860
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, changing `preFixupPhases` adds a new phase between `installPhase` and `fixupPhase`, whether they're overwritten or not (it's different from a `*Hook`).

Yes, you now get screwed if a package specifies `phases = ...` but that typically causes borkage in any package (because everyone who does that doesn't know they need `fixupPhase` so now you get manpages in wrong places or huge closures due to not shrinking rpaths).
