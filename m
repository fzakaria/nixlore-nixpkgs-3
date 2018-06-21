From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build
Date: Thu, 21 Jun 2018 07:31:32 +0000
Message-ID: <37619.c399004515@nixpkgs.nixlore.dev>
In-Reply-To: <37619@nixpkgs.nixlore.dev>
References: <37619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-399004515
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The build is broken still it would seem.  Left my machine trying to `nixos-rebuild switch --upgrade`, which included a LibreOffice upgrade and it looks like a problem with the tests, to my untrained eye:
>
>```
>/build/libreoffice-6.0.3.2/xmlsecurity/qa/unit/signing/signing.cxx:453:SigningTest::testOOXMLPartial
>assertion failed
>- Expression: (nActual == SignatureState::NOTVALIDATED || nActual == SignatureState::PARTIAL_OK)
>- 2

`6.0.3.2` is the channel revision, not the `master` branch revision — _this_ problem has been already fixed by not using global `xmlsec`.
