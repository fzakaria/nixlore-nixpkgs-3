From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Tue, 18 Feb 2020 13:34:29 +0000
Message-ID: <75786.c587462370@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-587462370
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the xontrib in nix, looks like the modules just need to be on the $PYTHONPATH, so perhaps we just need to wrap xonsh like we wrap python [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/default.nix) [wrapper.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrapper.nix) [with-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/with-packages.nix). Perhaps we could even just use the python wrapper.nix.

I might have a play around with xonsh, and then if you haven't already, try to package stuff for it. Until then, you could try installing xontrib-z into some path, then putting that into your $PYTHONPATH?
