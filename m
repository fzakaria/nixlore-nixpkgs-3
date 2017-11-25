From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 07:04:08 +0000
Message-ID: <31884.c346923371@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346923371
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what exactly you want, but typically one uses `tryEval` to catch `throw`s, `assert`s and some other evaluation problems.  We have some places in nixpkgs using it, e.g. `<nixpkgs/pkgs/top-level/release-lib.nix>` used for Hydra's jobsets.
