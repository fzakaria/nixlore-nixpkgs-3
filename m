From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Wed, 18 May 2016 15:00:12 +0000
Message-ID: <10950.c220054133@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-220054133
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up for new instance of this error:
glxgears is only 32Bit with 
     `nix-build -E 'with import ./. {}; pkgsi686Linux.steamPackages.steam-runtime-wrapped.override {newStdcpp = true; }'`
and 64Bit with
`nix-build -E 'with import ./. {}; steamPackages.steam-runtime-wrapped.override { newStdcpp =  true; }'`
Both run fine.
