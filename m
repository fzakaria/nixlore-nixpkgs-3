From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sun, 08 Sep 2019 10:26:05 +0000
Message-ID: <65354.c529189560@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-529189560
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: Qt5Keychain
`qtkeychain` defaults to qt4 (withQt5 ? false) for some reason, so overriding qtkeychain like this 
```
let qtkeychain-qt5 = qtkeychain.override {                                                                                                                                                  
      inherit qtbase qttools;                                                                                                                                                               
      withQt5 = true;                                                                                                                                                                       
    };
in stdenv.mkDerivation ...
  ...
  buildInputs = [ ... qtkeychain-qt5
  ....
```
fixes that issue.

Additionally you'll need to add `olm` to `buildInputs`.
I got it to build like this.
