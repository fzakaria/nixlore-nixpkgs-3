From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftPackages.swift-build: fix code signing on Darwin
Date: Fri, 01 Jan 2027 09:06:37 +0000
Message-ID: <609337.c8277601375@nixpkgs.nixlore.dev>
In-Reply-To: <609337@nixpkgs.nixlore.dev>
References: <609337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609337#issuecomment-8277601375
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @booxter, and sorry I missed #604832! I actually started out with the same change to `CodeSign.xcspec`, but later found that `CopySwiftLibs` also sets `CODESIGN_ALLOCATE`, so I ended up moving the fix to `computeCodeSigningEnvironment` to cover both cases.

I think the signing issue is covered now, but the `postPatch` cleanup in your PR still looks worthwhile to me.
