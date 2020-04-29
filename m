From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 14:24:40 +0000
Message-ID: <52457.c621245073@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621245073
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when the ~~¿nixpkgs’s cc-wrapper passes `-isystem ${dev}/include` to the compiler? (I thought it only does this for dependencies, maybe it comes from other place)~~, Qt marks it as a system include path:

https://github.com/qt/qtbase/blob/3b4211ec47c98c09e2b96c77df1f8f0833c92793/mkspecs/features/toolchain.prf#L77-L82

and qmake’s pkg-config generator considers it unnecessary to add to the `.pc` file since it will be available anyway:

https://github.com/qt/qtbase/blob/b4e17a48646a1d2156b7d56ab6003db46af79cec/qmake/generators/makefile.cpp#L3391-L3392

And it is in fact right, the cc-wrapper will add `-isystem ${dev}/include`

https://github.com/NixOS/nixpkgs/blob/f7ac956a2b5b8c7f3a50c63547af493c68372169/pkgs/build-support/cc-wrapper/setup-hook.sh#L71-L73

so C/C++ compilers should have no problem finding the headers.
