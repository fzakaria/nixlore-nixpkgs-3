From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sat, 16 May 2015 11:42:32 +0000
Message-ID: <7792.c102614794@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-102614794
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti , it did get worse. Previously the main source of non-determinism was that some names in the interface file could come out different in presence of parallel builds. At that point we had a workaround which was switching parallel builds off.

The issue in 7.10.1 is a different problem. Whether it existed in 7.8.x and whether it still exists in GHC HEAD I don't know, but vanilla 7.10.1 _is_ worse non-determinism wise because we don't even have a workaround this time.
