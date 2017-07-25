From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Tue, 25 Jul 2017 06:01:05 +0000
Message-ID: <18194.c317638091@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-317638091
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This is more of a python36 issue. While `nix-shell -p gdal` and `nix-shell -p python27Packages.gdal` work for me, `nix-shell -p python36Packages.gdal` is broken. So are other compiled python libraries like: [pandas](https://hydra.nixos.org/job/nixpkgs/trunk/python36Packages.pandas.x86_64-darwin) [edit: Ok. This one seems broken for a different reason]. I think this is an incarnation of the "setuptools ignores that you need `clang++` for C++ and simply uses the `clang` frontend." (Which works for the xcode clang, because it includes C++ headers, but not for ours)
