From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build toolchain for bare-metal arm
Date: Wed, 12 Dec 2018 11:55:05 +0000
Message-ID: <51907.c446562040@nixpkgs.nixlore.dev>
In-Reply-To: <51907@nixpkgs.nixlore.dev>
References: <51907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51907#issuecomment-446562040
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer (for https://github.com/NixOS/nixpkgs/commit/c327df544ae0875ce71b0a82ae7a650a8e34a268)

I don't think `pkgsCross.arm-embedded.buildPackages.gcc` is a proper replacement for `gcc-arm-embedded`, as `gcc-arm-embedded` was ARM's GCC fork, which has if I remember correctly a few changes, as illustrated by this issue.

Maybe it'd be possible to have `pkgsCross.arm-embedded.buildPackages.gcc` actually build from the correct GCC distribution (I don't know enough the new cross infrastructure to assert anything here), but as it currently stands I think removal of `gcc-arm-embedded` was premature --- also, I'm not sure whether we'd actually want `pkgsCross`'s GCC to be ARM's fork.

What is your opinion on this matter?
