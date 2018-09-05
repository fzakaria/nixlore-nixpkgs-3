From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyopenssl: Disable some tests, for libressl support.
Date: Wed, 05 Sep 2018 19:59:31 +0000
Message-ID: <46072.rc215406331@nixpkgs.nixlore.dev>
In-Reply-To: <46072.rc215203954@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev> <46072.rc215203954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072#discussion_r215406331
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
> @@ -26,6 +26,19 @@ buildPythonPackage rec {
> [...]
> +    sed -i 's/test_npn_success/noop/' tests/test_ssl.py
> +    sed -i 's/test_use_certificate_chain_file_unicode/noop/' tests/test_ssl.py
> +    sed -i 's/test_use_certificate_chain_file_bytes/noop/' tests/test_ssl.py
> +    sed -i 's/test_add_extra_chain_cert/noop/' tests/test_ssl.py
> +    sed -i 's/test_set_session_id_fail/noop/' tests/test_ssl.py
> +    sed -i 's/test_verify_with_revoked/noop/' tests/test_crypto.py
> +    sed -i 's/test_set_notAfter/noop/' tests/test_crypto.py
> +    sed -i 's/test_set_notBefore/noop/' tests/test_crypto.py

Ah, interesting. What would you recommend: should I make the derivation accept `libressl` as well, and do a literal `!=` comparison between the `openssl` and `libressl` attributes?
