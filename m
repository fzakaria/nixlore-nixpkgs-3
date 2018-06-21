From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build
Date: Thu, 21 Jun 2018 06:41:35 +0000
Message-ID: <37619.c398993338@nixpkgs.nixlore.dev>
In-Reply-To: <37619@nixpkgs.nixlore.dev>
References: <37619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-398993338
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is broken still it would seem.  Left my machine trying to `nixos-rebuild switch --upgrade`, which included a LibreOffice upgrade and it looks like a problem with the tests, to my untrained eye:

```
/build/libreoffice-6.0.3.2/xmlsecurity/qa/unit/signing/signing.cxx:453:SigningTest::testOOXMLPartial
assertion failed
- Expression: (nActual == SignatureState::NOTVALIDATED || nActual == SignatureState::PARTIAL_OK)
- 2


/build/libreoffice-6.0.3.2/xmlsecurity/qa/unit/signing/signing.cxx:524:SigningTest::test96097Calc
assertion failed
- Expression: (nActual == SignatureState::OK || nActual == SignatureState::NOTVALIDATED || nActual == SignatureState::INVALID)
- 2

/build/libreoffice-6.0.3.2/xmlsecurity/qa/unit/signing/signing.cxx:572:SigningTest::test96097Doc
assertion failed
- Expression: (nActual == SignatureState::OK || nActual == SignatureState::NOTVALIDATED || nActual == SignatureState::INVALID)
- 2
...

make[1]: *** [/build/libreoffice-6.0.3.2/solenv/gbuild/CppunitTest.mk:115: /build/libreoffice-6.0.3.2/workdir/CppunitTest/xmlsecurity_signing.test] Error 1
make: *** [Makefile:270: build] Error 2
[LibreOfficeBuildFailure.txt](https://github.com/NixOS/nixpkgs/files/2122438/LibreOfficeBuildFailure.txt)


etc.
```

My buffer only goes back so far, but I've attached what I have.

I hope this helps with the troubleshooting.
