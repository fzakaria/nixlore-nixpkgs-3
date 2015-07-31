From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with nix-build
Date: Fri, 31 Jul 2015 20:40:51 +0000
Message-ID: <7712.c126807542@nixpkgs.nixlore.dev>
In-Reply-To: <7712@nixpkgs.nixlore.dev>
References: <7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7712#issuecomment-126807542
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it myself. And know what? it failed for me because of interactive mode of builder. Setting 

```
  buildPhase = ''
    yes "" | ${python.interpreter} ./waf
  '';
```

fixed it and your error did not occure (tested against unstable)
