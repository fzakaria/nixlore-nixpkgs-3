From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 16.0.0 -> 16.1.0
Date: Thu, 22 Sep 2016 22:06:24 +0000
Message-ID: <18836.c249042143@nixpkgs.nixlore.dev>
In-Reply-To: <18836@nixpkgs.nixlore.dev>
References: <18836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18836#issuecomment-249042143
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a test that fails on darwin
```
=================================== FAILURES ===================================
___________ TestGOSTCertificate.test_numeric_string_x509_name_entry ____________

self = <tests.hazmat.backends.test_openssl.TestGOSTCertificate object at 0x14d6d4f90>

    def test_numeric_string_x509_name_entry(self):
        cert = _load_cert(
            os.path.join("x509", "e-trust.ru.der"),
            x509.load_der_x509_certificate,
            backend
        )
        if (
            not backend._lib.CRYPTOGRAPHY_OPENSSL_110_OR_GREATER or
            backend._lib.CRYPTOGRAPHY_IS_LIBRESSL
        ):
            with pytest.raises(ValueError) as exc:
>               cert.subject
E               Failed: DID NOT RAISE

tests/hazmat/backends/test_openssl.py:736: Failed
=========== 1 failed, 150010 passed, 11329 skipped in 678.99 seconds ===========
builder for ‘/nix/store/r6zb0xxdabkgw85cjadzfd7dbymga95j-python2.7-cryptography-1.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/iwahc903b53a9cqyvn0m0y7xm40sd7cy-python2.7-pyopenssl-16.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/iwahc903b53a9cqyvn0m0y7xm40sd7cy-python2.7-pyopenssl-16.1.0.drv’ failed
```
