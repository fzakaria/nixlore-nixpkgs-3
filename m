From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 14:37:26 +0000
Message-ID: <52457.c621253186@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621253186
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtojnar: Do you think we can build Qt differently so that the .pc-files are generated correctly?
> It's not clear to me how the files are created.

There are two things I do not understand:

1. How does the `${qtsvg}/dev` get into the `QMAKE_DEFAULT_INCDIRS` variable when building `qtsvg`? (Assuming, I diagnosed the correct [qmake line](https://github.com/qt/qtbase/blob/b4e17a48646a1d2156b7d56ab6003db46af79cec/qmake/generators/makefile.cpp#L3391-L3392), maybe try patching the line to run unconditionally to verify.)
2. What causes a problem for you. The cc-wrapper make sure the `includedir` is visible to the compiler, even when `-I ${includedir}` is omitted from the `.pc` file (or there is no `.pc` file at all). Does MOC use something else than the compiler from `$CXX`? What is the error message?

I am not familiar with Qt at all so for further debugging, someone like @ttuegel will be needed.
