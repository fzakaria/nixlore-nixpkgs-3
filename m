From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.64.0 -> 7.65.0
Date: Thu, 23 May 2019 01:46:41 +0000
Message-ID: <61926.c495036275@nixpkgs.nixlore.dev>
In-Reply-To: <61926@nixpkgs.nixlore.dev>
References: <61926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61926#issuecomment-495036275
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good. This builds:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/dtzWill/nixpkgs/archive/update/curl-7.65.0.tar.gz"; }) {}; pkgs.curl)'
```
And runs:
```
$ ./result-bin/bin/curl http://neverssl.com
<html>
    <head>
        <title>NeverSSL - helping you get online</title>
[...snipped...]
```
