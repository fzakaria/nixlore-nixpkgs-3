From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Tue, 01 Apr 2014 15:13:17 +0000
Message-ID: <2050.c39217215@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-39217215
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think loading configurations from `/etc/fonts-nix` would entirely solve the problem of #1827. It is very difficult to write the "inverse" of a configuration so that loading one file undoes a previous file. If you want to override a default configuration file, you must first stop fontconfig from ever loading it.

Would setting `FONTCONFIG_FILE` or `FONTCONFIG_PATH` override the Nix store settings completely? That is, if I set `FONTCONFIG_FILE` globally, would my fontconfig _ever_ load the configuration in the Nix store? If the answer is "no," then I think that's fine.
