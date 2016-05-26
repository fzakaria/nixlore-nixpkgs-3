From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.enableFontDir` doesn't produce a fonts directory
Date: Thu, 26 May 2016 11:52:06 +0000
Message-ID: <15194.c221850219@nixpkgs.nixlore.dev>
In-Reply-To: <15194@nixpkgs.nixlore.dev>
References: <15194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15194#issuecomment-221850219
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please write this in `configuration.nix` (and not in `config.nix` as you said in the issue description)?

``` nix
{
  fonts = {
    enableFontDir = true;
    enableGhostscriptFonts = true;
    fonts = with pkgs; [
      cantarell_fonts
    ];
  };
}
```

Do you have the directory now?
