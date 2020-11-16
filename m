From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scilab-bin: error while loading shared library libstdc++.so.6
Date: Mon, 16 Nov 2020 10:57:46 +0000
Message-ID: <70319.c727904101@nixpkgs.nixlore.dev>
In-Reply-To: <70319@nixpkgs.nixlore.dev>
References: <70319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70319#issuecomment-727904101
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now if you want to run scilab you can use:
```bash
LD_LIBRARY_PATH=$(nix eval --raw nixpkgs.stdenv.cc.cc.lib)/lib scilab
```
It will fix the issue with libstdc++, although personally I am still having issue with viewing the gui.
Also if you are having issue with Look and feel it is due to gtk2 missing, you can temporarily fix it by 
```bash
LD_LIBRARY_PATH=$(nix eval --raw nixpkgs.stdenv.cc.cc.lib)/lib:$(nix eval --raw nixpkgs.gtk2)/lib scilab
```
Didn't really help me but I hope someone will find it useful.
