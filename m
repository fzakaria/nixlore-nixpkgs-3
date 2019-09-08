From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: fix qt wrapper
Date: Sun, 08 Sep 2019 15:00:18 +0000
Message-ID: <68309.c529210904@nixpkgs.nixlore.dev>
In-Reply-To: <68309@nixpkgs.nixlore.dev>
References: <68309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68309#issuecomment-529210904
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you change
```
supercollider = libsForQt5.callPackage ../../../development/interpreters/supercollider
```
to
```
supercollider_single_prec = supercollider.override {  fftw = fftwSinglePrec; };
```
