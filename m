From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyxdg: AttributeError: 'MenuEntry' object has no attribute 'Type' on KDE plasma
Date: Mon, 08 Jun 2020 15:02:20 +0000
Message-ID: <88593.c640686400@nixpkgs.nixlore.dev>
In-Reply-To: <88593@nixpkgs.nixlore.dev>
References: <88593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88593#issuecomment-640686400
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs snippet to make an executable script that tests the issue
```nix
writers.writePython3 "pyxdg-test" { libraries = [ python3Packages.pyxdg ]; } ''
from xdg.Menu import parse
parse()
''
