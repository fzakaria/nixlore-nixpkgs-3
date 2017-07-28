From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Fri, 28 Jul 2017 16:36:23 +0000
Message-ID: <27694.c318702045@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318702045
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're building for the exact same architecture but a different physical machine, I don't believe that's considered cross compilation.

That's not what I'm saying ... In that case `build=host`, i.e. non-cross.

Consider

```nix
{ stdenv, bc }:

stdenv.mkDerivation rec {
  name = "native-capture";
  nativeBuildInputs = [ bc ];
  buildCommand = ''
     echo $nativeBuildInputs >$out
  '';
}
```

The closure of the result will contain `bc` &c. This is what I mean by absence of enforcement. The builder is free to capture references to "native" build inputs, so there is no distinction between `buildInputs` and `nativeBuildInputs` in that regard.
