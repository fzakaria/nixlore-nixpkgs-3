From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: change default keyType to ec256
Date: Sun, 22 Mar 2020 14:08:51 +0000
Message-ID: <83121.c602206273@nixpkgs.nixlore.dev>
In-Reply-To: <83121@nixpkgs.nixlore.dev>
References: <83121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83121#issuecomment-602206273
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92

> This rises the question if elliptic curves are ready for general use as a default or if we should wait longer.

I personally think it's fine; [Mozilla's TLS config guidelines](https://wiki.mozilla.org/Security/Server_Side_TLS#Intermediate_compatibility_.28recommended.29) which we use for `services.nginx.recommendedTlsSettings` recommend P-256 for certificates:

>  * ECDSA certificates are recommended over RSA certificates, as they allow the use of ECDHE with Windows 7 clients using Internet Explorer 11, as well as allow connections from IE11 on Windows Server 2008 R2

I'm surprised to hear iOS libraries don't support ECDSA when the browser does, but I think the general performance difference on mobile platforms vs. RSA probably outweighs the fuss of tweaking settings for developers. I'm not sure what problem you're having with Android; the [Android docs](https://developer.android.com/guide/topics/security/cryptography#choose-algorithm) suggest that the API should support ECDSA natively, and the SSL Labs [report for my site](https://www.ssllabs.com/ssltest/analyze.html?d=emily.moe&latest) says that handshakes work fine with `ec256` certificates and `recommendedTlsSettings` back to Android 4.4.2 / iOS 9.

@grahamc We also specify preferred key algorithms and ciphers for OpenSSH; in general I think it's reasonable to be opinionated by default about cryptography configuration policy as many package/system defaults are woefully outdated and insecure, though for ACME deferring to client logic would probably be fine too.

@ldez Opened https://github.com/go-acme/lego/issues/1091, thanks! I'm not sure this should really qualify as a breaking change since any client that supports P-384 should support P-256 and it'll only affect certificate generation.
