From: "nicflores" <nicflores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl fails to download from a redirected url
Date: Tue, 20 Feb 2018 22:56:54 +0000
Message-ID: <35253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35253
X-GitHub-Login: nicflores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Passing -L in `curlOpts` to `fetchurl` doesn't follow redirects.

### Steps to reproduce
Using the following nix expression:
```
with import <nixpkgs>{};

stdenv.mkDerivation rec {
  name = "My-Tool";
  version = "0.6.3";

  src = fetchurl {
    curlOpts = "-i -L -H \'Accept:application/octet-stream\'";
    url = https://<githb-token>:@api.github.com/repos/<owner>/<repo>/releases/assets/<asset-id>;
    sha256 = "ba2af69f6b37adce6c6368d001d5bd4f30c6e3aa19e13d276e43002a3a195f38";
  };

  phases = "installPhase";

  installPhase = ''
    mkdir -p $out/bin
    cp ${src} $out/bin/mytool.jar
  '';

}
```
only pulls down the json file associated with the GitHub url.

## Technical details
Running, what I think, is the actual invocation of the `curl` command called by `fetchurl` does work locally:
```
curl --retry 3 --disable-epsv --cookie-jar cookies --insecure --location --max-redirs 20 -L -H 'Accept:application/octet-stream' https://<token>:@api.github.com/repos/<owner>/<repo>/releases/assets/<id> > mytool.jar
```
Here's my env info:
```
[demo@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


[demo@nixos:~]$ curl --version
curl 7.57.0 (x86_64-pc-linux-gnu) libcurl/7.57.0 OpenSSL/1.0.2m zlib/1.2.11 libssh2/1.8.0 nghttp2/1.20.0
Release-Date: 2017-11-29
Protocols: dict file ftp ftps gopher http https imap imaps pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: AsynchDNS IPv6 Largefile NTLM NTLM_WB SSL libz TLS-SRP HTTP2 UnixSockets HTTPS-proxy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35253
