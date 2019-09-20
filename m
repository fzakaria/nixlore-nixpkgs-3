From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: add darwin support, set myself as maintainer
Date: Fri, 20 Sep 2019 20:14:44 +0000
Message-ID: <68709.r291373869@nixpkgs.nixlore.dev>
In-Reply-To: <68709@nixpkgs.nixlore.dev>
References: <68709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68709#pullrequestreview-291373869
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new expression has a lot of duplication with the default variant, conditionalizing the sources and patchelf calls would be better.

eg.

```nix
buildPhase = ''
  runHook preBuild
  ${stdenv.lib.optionalString stdenv.isLinux ''    
    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ./dotnet
    patchelf --set-rpath "${rpath}" ./dotnet
    find -type f -name "*.so" -exec patchelf --set-rpath '$ORIGIN:${rpath}' {} \;
  ''}
  echo -n "dotnet-sdk version: "
  ./dotnet --version
  runHook postBuild
'';
```
