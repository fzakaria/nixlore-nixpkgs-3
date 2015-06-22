From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Mon, 22 Jun 2015 06:04:25 +0000
Message-ID: <8431.c114014602@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-114014602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, as the behavior changes without changing the certificate bundle. However, curl from _both_ revisions you specified fail for me (but my own still succeeds).

```
$ ./result/bin/curl -v -L https://s3.amazonaws.com
* Rebuilt URL to: https://s3.amazonaws.com/
*   Trying 54.231.12.136...
* Connected to s3.amazonaws.com (54.231.12.136) port 443 (#0)
* Cipher selection: ALL:!EXPORT:!EXPORT40:!EXPORT56:!aNULL:!LOW:!RC4:@STRENGTH
* successfully set certificate verify locations:
*   CAfile: /etc/ssl/certs/ca-certificates.crt
  CApath: none
* TLSv1.2, TLS handshake, Client hello (1):
* TLSv1.2, TLS handshake, Server hello (2):
* TLSv1.2, TLS handshake, CERT (11):
* TLSv1.2, TLS alert, Server hello (2):
* SSL certificate problem: unable to get local issuer certificate
* Closing connection 0
curl: (60) SSL certificate problem: unable to get local issuer certificate
...
```
