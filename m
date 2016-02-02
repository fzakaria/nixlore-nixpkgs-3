From: "oconnore" <oconnore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $SSL_CERT_FILE doesn't allow curl to verify connection
Date: Tue, 02 Feb 2016 05:42:18 +0000
Message-ID: <12764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12764
X-GitHub-Login: oconnore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> echo $SSL_CERT_FILE
/home/ec/.nix-profile/etc/ssl/certs/ca-bundle.crt
> cat $SSL_CERT_FILE
##
## Bundle of CA Root Certificates
##
## Certificate data from Mozilla as of: Mon Nov  9 05:12:59 2015
...
> curl https://nixos.org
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
> curl https://nixos.org --cacert $SSL_CERT_FILE
<!DOCTYPE html>

<html lang="en">

  <head>
...
```
This is strange, given: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix#L46

My current curl version is: /nix/store/ilnak4ac82mkgrks5s525myb68gyr26b-curl-7.45.0/bin/curl which matches https://nixos.org/releases/nixpkgs/nixpkgs-16.03pre75806.77f8f35/MANIFEST

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12764
