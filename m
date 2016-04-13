From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build wkhtmltopdf since upgraded to 16.03 channel
Date: Wed, 13 Apr 2016 22:03:04 +0000
Message-ID: <14422.c209666933@nixpkgs.nixlore.dev>
In-Reply-To: <14422@nixpkgs.nixlore.dev>
References: <14422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14422#issuecomment-209666933
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have talked too fast: `wkhtmltopdf` now compiles but it seems to fail when it needs to use SSL/TLS (either accessing a web page or one of its resources through HTTPS).

```
# nixos-version
16.03.581.e409886 (Emu)
# wkhtmltopdf -V
wkhtmltopdf 0.12.3.2 (with patched qt)
```

This works (only HTTP):

```
# wkhtmltopdf http://php.net test.pdf
Loading pages (1/6)
libpng warning: iCCP: known incorrect sRGB profile           ] 52%
Counting pages (2/6)
Resolving links (4/6)
Loading headers and footers (5/6)
Printing pages (6/6)
Done
```

But this doesn't:

```
# wkhtmltopdf https://github.com test.pdf
Loading pages (1/6)
QSslSocket: cannot call unresolved function TLSv1_client_method10%
QSslSocket: cannot call unresolved function SSL_CTX_new
QSslSocket: cannot call unresolved function SSL_library_init
QSslSocket: cannot call unresolved function ERR_get_error
Error: Failed loading page https://github.com (sometimes it will work just to ignore this error with --load-error-handling ignore)
Exit with code 1 due to network error: UnknownNetworkError
```

Any idea of what could be wrong?
