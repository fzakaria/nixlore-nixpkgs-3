From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new: 4 extra test/examples for the apache redwax modules
Date: Thu, 03 Dec 2026 01:04:35 +0000
Message-ID: <82657.c7363921909@nixpkgs.nixlore.dev>
In-Reply-To: <82657@nixpkgs.nixlore.dev>
References: <82657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82657#issuecomment-7363921909
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Rebased onto master (with `stdenv.lib` → `lib`), none of the 4 tests passes on x86_64-linux:
- `redwax-revoke-crl`/`-ocsp`: activation fails because OpenSSL 3.5 rejects `authorityKeyIdentifier = keyid,issuer` in `[usr_cert]` with `openssl req -extensions usr_cert` ("no issuer certificate").
- `redwax-sign`/`-timeserver`: httpd starts before the activation script writes the certs (`SSLCertificateFile: file '/data/http/.../server.pem' does not exist`), so `wait_for_unit("httpd.service")` hangs.
- `redwax-revoke-ocsp` doesn't assert revocation: `openssl ocsp ... -resp_text` exits 0 for revoked certs too.
- The CRL check passes `-CRLfile` without `-crl_check`, so the CRL isn't enforced.
