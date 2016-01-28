From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Thu, 28 Jan 2016 16:40:09 +0000
Message-ID: <8486.c176275164@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-176275164
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now able to tell where openssl finds its default certificates.

Python relies on openssl defaults when using the ssl module.
The default value comes from `X509_CERT_FILE` defined by https://github.com/openssl/openssl/blob/master/crypto/include/internal/cryptlib.h.

If we want to define once and for all the certificate store store, whe should probably modify it.

That being said, the variable is set to `SSLCERTS:cert.pem`, so we need to reverse engineer the build scripts to find an entry point. This may not be sane :-).

As a side note, the requests module is unaffected because it comes with its own certificates...
