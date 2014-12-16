From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Tue, 16 Dec 2014 02:32:42 +0000
Message-ID: <5349.c67103657@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-67103657
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with `CURL_CA_BUNDLE=/etc/pki/ca-trust/extracted/openssl/ca-bundle.trust.crt` does seem to fix the above warning, so I think it's definitely a certificate issue.

For an easier repro, I notice that nix-prefetch-url fails with similar symptoms (which are also fixed by setting $CURL_CA_BUNDLE):

```
$ nix-prefetch-url 'https://pypi.python.org/packages/source/g/gmpy2/gmpy2-2.0.4.zip'
curl: (60) SSL certificate problem: unable to get local issuer certificate
More details here: http://curl.haxx.se/docs/sslcerts.html

[ ... ]

/home/tim/.nix-profile/bin/nix-prefetch-url: download of ‘https://pypi.python.org/packages/source/g/gmpy2/gmpy2-2.0.4.zip’ failed
```
