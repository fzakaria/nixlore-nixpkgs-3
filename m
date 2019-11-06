From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: Allow specification of dependencies
Date: Wed, 06 Nov 2019 19:11:55 +0000
Message-ID: <56840.c550457498@nixpkgs.nixlore.dev>
In-Reply-To: <56840@nixpkgs.nixlore.dev>
References: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840#issuecomment-550457498
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a current upstream discussion about this: https://tug.org/pipermail/tex-live/2019-November/044274.html
Whatever dependencies that will be added to upstream, we are going to be able to pick up on next update automatically since we parse their tlpdb file. We can pick those up even sooner by making an override at
https://github.com/NixOS/nixpkgs/blob/2e52f98ddbe9ddd91f65f8df471d84e1e4077bdf/pkgs/tools/typesetting/tex/texlive/default.nix#L39

Also, people who don't mind using XeTeX could try `tectonic` (can be installed from nixpkgs), it does dependency download "on the fly".
