From: "DerSaidin" <DerSaidin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sat, 09 Feb 2019 09:29:21 +0000
Message-ID: <47932.c462028975@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-462028975
X-GitHub-Login: DerSaidin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting "glXChooseVisual failed" after changing from 18.09 channel 4.19 to unstable 4.19 (also tried on unstable 4.20).

I had `hardware.opengl.driSupport32Bit = true;` (as a post above suggests) the whole time (needed for it to work on the first channel I was on).

Doing `nix-env --uninstall steam; nix-env -i steam` seems to have fixed it.
