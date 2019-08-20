From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joypixels: init at 5.0.2
Date: Tue, 20 Aug 2019 03:34:34 +0000
Message-ID: <67014.c522839053@nixpkgs.nixlore.dev>
In-Reply-To: <67014@nixpkgs.nixlore.dev>
References: <67014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67014#issuecomment-522839053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to enable it with the following in my `configuration.nix`:

```nix
  fonts = {
    fonts = with pkgs; [
      # noto-fonts-emoji # needs to be commented out for some reason, even though the fontconfig file redirects Noto to this font
      joypixels
    ];

    fontconfig.confPackages = [ pkgs.joypixels ];

    fontconfig.penultimate.enable = false; # why this is needed?
  };
```
