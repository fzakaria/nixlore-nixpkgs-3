From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Wed, 10 Apr 2019 20:09:19 +0000
Message-ID: <54634.c481843161@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-481843161
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst Try adding following to your `targetPkgs`:
```nix
gfortran.cc
(pkgs.runCommand "openblas64_" {} ''
  mkdir -p "$out"/lib/
  ln -s ${openblasCompat}/lib/libopenblas.so "$out"/lib/libopenblas64_.so.0
'')
```
