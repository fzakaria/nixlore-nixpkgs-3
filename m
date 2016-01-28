From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Thu, 28 Jan 2016 16:06:07 +0000
Message-ID: <8486.c176250448@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-176250448
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I figured out the bottom of this issue.

The normal behaviour is to have the path to the SSL_CERT_FILE hardcoded into the executable.
This leaves SSL_CERT_FILE to modify the behaviour of some invocations.

However, python has has no hardcoded path, hence the need to always have SSL_CERT_FILE defined in its environment for ssl to work properly.

Proof (kinda :-))

<pre>
$ echo $SSL_CERT_FILE
**/etc/ssl/certs/ca-certificates.crt**
$ readlink /etc/ssl/certs/ca-certificates.crt
/etc/static/ssl/certs/ca-certificates.crt
$ readlink /etc/static/ssl/certs/ca-certificates.crt
/nix/store/vnwwmdmw1895ilipj5lykps83hfrdyhp-ca-bundle.crt
$ python3
Python 3.4.4 (default, Dec 21 2015, 06:01:07)
[GCC 4.9.3] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ssl
>>> ssl.get_default_verify_paths()
DefaultVerifyPaths(
    cafile='**/etc/ssl/certs/ca-certificates.crt**',
    capath='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/certs',
    openssl_cafile_env='SSL_CERT_FILE',
    openssl_cafile='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/cert.pem',
    openssl_capath_env='SSL_CERT_DIR',
    openssl_capath='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/certs')
$ unset SSL_CERT_FILE
$ python3
Python 3.4.4 (default, Dec 21 2015, 06:01:07)
[GCC 4.9.3] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ssl
>>> ssl.get_default_verify_paths()
DefaultVerifyPaths(
    cafile=**None**,
    capath='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/certs',
    openssl_cafile_env='SSL_CERT_FILE',
    openssl_cafile='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/cert.pem',
    openssl_capath_env='SSL_CERT_DIR',
    openssl_capath='/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/certs')
</pre>

By the way, `/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc/ssl/cert.pem` does not even exist in `/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/`.
```
$ tree /nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc 
/nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/etc
└── ssl
    ├── certs
    ├── openssl.cnf
    └── private
```
Similar issue happened on other linux distros.
This [question on StackExchange](http://unix.stackexchange.com/questions/176294/what-should-i-do-about-python-2-7-9-not-looking-for-ssl-certificates-in-the-righ) refers to a [FreeBSD issue similar to ours](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=196431), and containing more explanations on how python finds SSL files.

@zimbatm, it seems you are right, this should be hardcoded in the executable, but how ?
For now, python cannot work without SSL_CERT_FILE, unless recently fixed ?
There is also the possibility that python uses other environment variables to make SSL work.

So, how the hell do apps find their SSL config ? (#8247)
@vcunat, how can I help with #8247 ?

cc @4levels, for [the similar issue reported on the mailing list](http://lists.science.uu.nl/pipermail/nix-dev/2016-January/019361.html)
