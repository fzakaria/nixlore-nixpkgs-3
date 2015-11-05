From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 16:29:45 +0000
Message-ID: <10834.c154112942@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154112942
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, both issues are separate, but the first was fixed by trying to upgrade to v0.2.15.
Hence the second issue.
Actually, running manually unpackPhase/configurePhase/buildPhase in a
`nix-shell myOpenBLASOverride.nix` (code shown hereabove)
works as long as the nix-shell is not pure.

Do the nix-shell alter something else than env variables and functions? Because comparing the output of both `env` and `typeset` commands between a pure shell and a non-pure shell doesn't seem to show anything relevant to my problem.

Note that `gfortran` was NOT present on my machine (it's only in the nix store).
