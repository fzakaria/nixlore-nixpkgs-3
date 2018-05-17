From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Thu, 17 May 2018 12:09:13 +0000
Message-ID: <40470.c389844306@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389844306
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this addresses the concern: I run the `setup.py install` with --prefix and that works. I renamed the python bindings to libnl-python to prevent name clashes
`nix-shell -p 'python.withPackages(ps: with ps; [ libnl-python ])' --run "python -c 'import netlink'"` should work
