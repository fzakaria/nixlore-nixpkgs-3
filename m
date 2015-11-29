From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise: fix the file name and the hash
Date: Sun, 29 Nov 2015 18:19:11 +0000
Message-ID: <10664.c160442045@nixpkgs.nixlore.dev>
In-Reply-To: <10664@nixpkgs.nixlore.dev>
References: <10664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10664#issuecomment-160442045
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to do this to fix the sha sum 

```
  nixpkgs.config = {
     packageOverrides = pkgs:
     { renoise = (pkgs.lib.overrideDerivation pkgs.renoise ( attrs: {
         src = pkgs.requireFile {
       url = "";
       name = "rns_3_0_1_linux_x86_64.tar.gz";
       sha256 = "736f0c6f16fefdf26cc8d2dbafe69e0f6db09046acbe4d3fd63d53e04fbf386f";
     };
       }
      ));
  };
    allowUnfree = true;
  };
```
