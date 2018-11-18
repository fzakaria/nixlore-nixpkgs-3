From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to run 64 bit programs with wine?
Date: Sun, 18 Nov 2018 19:22:26 +0000
Message-ID: <50615.c439718260@nixpkgs.nixlore.dev>
In-Reply-To: <50615@nixpkgs.nixlore.dev>
References: <50615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50615#issuecomment-439718260
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to use ```winePackagesFor``` here:

```
nixpkgs.config.packageOverrides = pkgs: {
        wine = (pkgs.winePackagesFor "wine64").minimal;
    };
```

You can also use wineWowPackages.full which should support both 32 and 64.
