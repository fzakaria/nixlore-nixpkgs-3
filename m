From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Sun, 21 Jun 2015 12:13:06 +0000
Message-ID: <8431.c113892483@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-113892483
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar This might not be a Python only problem. Seems like Amazon's SSL certificates have a broken chain of trust lately. For example, trying to check `s3.amazonaws.com` using [SSLShopper's SSL Checker](https://www.sslshopper.com/ssl-checker.html#hostname=s3.amazonaws.com), I'm getting:

```
The certificate is not trusted in all web browsers. You may need to install an Intermediate/chain certificate to link it to a trusted root certificate. Learn more about this error. You can fix this by following Symantec's Certificate Installation Instructions for your server platform. Pay attention to the parts about Intermediate certificates.
```

and if I try with curl...

```
[bash:~]$ echo $SSL_CERT_FILE
/etc/ssl/certs/ca-certificates.crt

[bash:~]$ curl -L https://s3.amazonaws.com
curl: (60) SSL certificate problem: unable to get local issuer certificate
More details here: http://curl.haxx.se/docs/sslcerts.html

curl performs SSL certificate verification by default, using a "bundle"
 of Certificate Authority (CA) public keys (CA certs). If the default
 bundle file isn't adequate, you can specify an alternate file
 using the --cacert option.
If this HTTPS server uses a certificate signed by a CA represented in
 the bundle, the certificate verification probably failed due to a
 problem with the certificate (it might be expired, or the name might
 not match the domain name in the URL).
If you'd like to turn off curl's verification of the certificate, use
 the -k (or --insecure) option.
```
