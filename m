From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Fri, 29 Aug 2014 09:42:02 +0000
Message-ID: <3783.c53856367@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53856367
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, one of the great features of Nix (IMHO) is that you don't have to specify runtime dependencies explicitly. This goes against that. I don't want to have to specify that (say) findutils has a runtime dependency on glibc and coreutils. That's why I think it makes more sense to use `disallowedReferences`, since it doesn't require specifying all runtime dependencies, only the rare cases that you _don't_ want to show up in the closure.
