From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Wed, 14 Sep 2016 17:49:30 +0000
Message-ID: <18527.c247098139@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-247098139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr: by that you only added `config.config.nixpkgs...`, i.e. the nesting wasn't correct. It's a bit troublesome that `//` isn't "recursive". I'd probably use something like:

``` nix
let # to fix highlighting
  import yourNixpkgsPath {
    config = lib.recursiveUpdate config.nixpkgs { config.packageOverrides = {}; }; 
  }
```
