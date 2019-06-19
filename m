From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc8 fails to build on unstable
Date: Wed, 19 Jun 2019 19:06:00 +0000
Message-ID: <63293.c503689695@nixpkgs.nixlore.dev>
In-Reply-To: <63293@nixpkgs.nixlore.dev>
References: <63293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63293#issuecomment-503689695
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tired with
```
let
    ...
    buildStdenv =
      if (hostPlatform == targetPlatform) then
        stdenv
      else
        overrideCC stdenv buildPackages.gcc8;
in 
buildStdenv.mkDerivation ({
```

But that didn't help.
