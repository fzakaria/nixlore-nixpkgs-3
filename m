From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Tue, 03 Oct 2017 19:58:58 +0000
Message-ID: <28385.c333960168@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-333960168
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[[build output](https://gist.githubusercontent.com/lukeadams/78007a6692944f4d772a6bf528c504ae/raw/c3379cf8fbcdbd03169df376cda215f6590a359e/nix-build_qtbuild.txt)] [[tree of $out](https://gist.githubusercontent.com/lukeadams/78007a6692944f4d772a6bf528c504ae/raw/c3379cf8fbcdbd03169df376cda215f6590a359e/tree_qtbuild.txt)]
Here I overrode the installPhase with 
```
installPhase = ''
    make -j1 --ignore-errors install
'';
```
It generates the library directories in $out/lib, but doesn't copy contents over as seen in the tree output.
