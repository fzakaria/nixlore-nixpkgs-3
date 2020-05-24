From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Sun, 24 May 2020 01:01:34 +0000
Message-ID: <40835.c633161469@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-633161469
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh i suspect that won't work as `kicad` is a wrapper for `kicad.base`, which has `/share/kicad/scripting/` with a bunch of python scripts
`kicad` only exposes `/bin` with wrapped binaries, which pull in the libraries (3d models etc)


as these libraries add up to a few GB, i suspect using just `kicad.base` for `python.pkgs.kicad` is the better approach  
or even passing through a separated `kicad.py` output as previously suggested here


i'm not familiar with python bindings though
i'll try to get a test setup for plugins
