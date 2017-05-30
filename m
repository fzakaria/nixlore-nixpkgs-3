From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Tue, 30 May 2017 06:57:03 +0000
Message-ID: <26201.c304790942@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304790942
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will admit that this solution is perhaps a bit of overkill; the other PR is less so, though it could result in another RPATH error in the future (and this one would not, at least not due to RPATHs in /tmp).

@vcunat, can you confirm that I understand the patchelf behavior correctly (as described below)? If I am correct, your concern doesn't seem to apply unless there is a bug in patchelf.

The patchelf command added to the installPhase by this PR doesn't change the needed libraries, only the RPATHs to check for them, so if any of the paths has none of the needed libraries, they would be stripped during the fixup phase when `patchelf --shrink-rpath` is run (patchelf manpage: --shrink-rpath only keeps needed libraries).

As such, the only way I can see that a build-time dependency could be added as a runtime dependency is if both had the same RPATH...which effectively means that even the other PR would have this behavior, as a needed dependency would already be present at that path in any case.

It is entirely possible for a specific library to only need a subset of the build inputs at runtime, but again the unnecessary remaining paths would be removed from the full set generated from the build inputs, unless I am somehow misinterpreting the patchelf manpage or it is materially wrong in this regard.
