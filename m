From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Sun, 05 Feb 2017 22:19:52 +0000
Message-ID: <21993.c277554620@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-277554620
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have to change the definition of `pkgConfigs` to

    Set.map (over (localName . ident) ("system-"++)) (pkgs ["foo","bar"])

to avoid the name collision with the Haskell packages. Then refer to the system packages as `system-pango` etc. in `txt`.
