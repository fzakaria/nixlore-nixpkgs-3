From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Wed, 21 Sep 2016 16:51:06 +0000
Message-ID: <18067.c248673169@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-248673169
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `octave`, I use it on darwin, but I have this in my `config.nix`:
```
octave = pkgs.callPackage (<nixpkgs> + /pkgs/development/interpreters/octave) {
      openblas = pkgs.openblasCompat;
      jdk = null;
    };
```
Not sure if that counts as a fix.
