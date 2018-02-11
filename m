From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Additional CA trust certificates to be used in other packages
Date: Sun, 11 Feb 2018 19:58:21 +0000
Message-ID: <34855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34855
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Additional CA trust certificates added with ```security.pki.certificates``` as in (https://nixos.org/nixos/options.html#security.pki.certificates), are added to the system truststore (```/etc/static/ssl/certs/ca-certificates.crt```), but not to packages depending on ```${cacert}```.

### Steps to reproduce
Add an additional CA certificate trust using ```security.pki.certificates = [ (builtins.readFile myca.pem) ];```
Add pkgs ```citrix_receiver```.
```
[~] $ grep "MIIFVjCCAz6gAwIBAgIBATANBgkqhkiG9w0BAQsFADA8MQswCQYDVQQGEwJDSDEP" /etc/pki/tls/certs/ca-bundle.crt 
MIIFVjCCAz6gAwIBAgIBATANBgkqhkiG9w0BAQsFADA8MQswCQYDVQQGEwJDSDEP
[~] $ readlink /run/current-system/sw/bin/wfica
/nix/store/igbk08llylxdvpyp0glxfrjrs4ap80w2-citrix-receiver-13.8.0/bin/wfica
[~] $ grep "MIIFVjCCAz6gAwIBAgIBATANBgkqhkiG9w0BAQsFADA8MQswCQYDVQQGEwJDSDEP" /nix/store/igbk08llylxdvpyp0glxfrjrs4ap80w2-citrix-receiver-13.8.0/opt/citrix-icaclient/keystore/cacerts/*
[~] $ 
```
Software like ```citrix_receiver``` using an independent CA truststore. The behavior is reproducible with the nix package ```citrix_receiver```. The package executes in the post install:
```
awk 'BEGIN {c=0;} /BEGIN CERT/{c++} { print > "cert." c ".pem"}' < ${cacert}/etc/ssl/certs/ca-bundle.crt
```
## Technical details

Unfortunately I haven't had a look how this is currently implemented, neither I am sure what should the proper implementation be.
Some options are:
1. cacert module adds additional CA certificates defined with ```security.pki.certificates```
2. packages use the system truststore ```/etc/pki/tls/certs/ca-bundle.crt``` instead of ```${cacert}/etc/ssl/certs/ca-bundle.crt```
3. packages using it's own truststore, needs to define additional CA trusts in the packages

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34855
