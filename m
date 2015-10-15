From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Thu, 15 Oct 2015 11:53:56 +0000
Message-ID: <8299.c148365057@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-148365057
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, here is my own:

``` nix
  fonts = {
    fonts = with pkgs; [
      corefonts # Microsoft free fonts
      cm_unicode
      stix-otf
      dejavu_fonts
      ipafont
      source-code-pro
      #symbola (in hiatus)
    ];
    fontconfig = { 
      dpi = 120;
    };
  };
```
