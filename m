From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 06:39:45 +0000
Message-ID: <47504.c425621007@nixpkgs.nixlore.dev>
In-Reply-To: <47504@nixpkgs.nixlore.dev>
References: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504#issuecomment-425621007
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i resolve those missing library  with following config:
```
    configureFlags = [ 
      "--ghc-option=-optl=-static" 
      "--ghc-option=-optl=-pthread" 
      "--ghc-option=-optl=-L${pkgs.glibc.static}/lib" 
      "--ghc-option=-optl=-L${pkgs.gmp.override {withStatic=true;}}/lib" 
    ];
```

but the file size is still the same
