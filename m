From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages does not honor lowPrio
Date: Sat, 21 Dec 2019 15:37:45 +0000
Message-ID: <76135.c568189908@nixpkgs.nixlore.dev>
In-Reply-To: <76135@nixpkgs.nixlore.dev>
References: <76135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76135#issuecomment-568189908
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, there is `ignoreCollisions` argument which should allow to do things you want without the `lowPrio`, see https://nixos.org/nixpkgs/manual/#python.buildenv-function . If I remember correctly the `pyqt5` contains it's own copy of "sip", so, probably, you don't need the additional `sip`, so it's not clear why do you need to do this in the first place.
