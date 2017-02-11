From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-urllib3 fails to build against libreSSL
Date: Sat, 11 Feb 2017 08:09:03 +0000
Message-ID: <22616.c279129039@nixpkgs.nixlore.dev>
In-Reply-To: <22616@nixpkgs.nixlore.dev>
References: <22616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22616#issuecomment-279129039
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`urllib3` doesn't seem to explicitly depend on `openssl` so I guess it refers to whatever the Python interpreter is using. In that case
```
$ nix-build -E 'with import <nixpkgs> {}; let python = pkgs.python27.override{self=python; openssl=libressl;}; in python.pkgs.urllib3'
```
should do the job. Of course you would use openssl here instead of libressl.
