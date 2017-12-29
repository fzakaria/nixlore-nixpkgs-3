From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf required by some module compilation (on kernel >= 4.14.9)
Date: Fri, 29 Dec 2017 14:03:13 +0000
Message-ID: <33166.c354449783@nixpkgs.nixlore.dev>
In-Reply-To: <33166@nixpkgs.nixlore.dev>
References: <33166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33166#issuecomment-354449783
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we not duplicate this `stdenv.lib.optional (stdenv.lib.versionAtLeast kernel.version "4.14") libelf` logic in multiple places? Instead, have the kernel package set `passthru.moduleBuildDependencies` (or something) and use that in the module packages.
