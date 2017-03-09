From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Thu, 09 Mar 2017 14:25:35 +0000
Message-ID: <1915.c285364742@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-285364742
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp There’s two axis:

1. native vs non-native: Whether the binaries have to be compiled to the target arch (non-native) or not (native)
2. propagated vs not propagated: Whether dependencies of a package can be seen transitively (that is by callers of the package) (propagated) or not (not propagated).

Python needs `propagatedBuildInputs` for package dependencies, since a package needs the full transitive closure of dependencies at runtime (because imports are resolved at runtime).
I’m not sure whether `nativeBuildInputs` even makes sense for python packages.

I hope that’s correct.
