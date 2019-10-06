From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: 3.57.0 -> 3.59.2
Date: Sun, 06 Oct 2019 12:40:05 +0000
Message-ID: <70160.c538743335@nixpkgs.nixlore.dev>
In-Reply-To: <70160@nixpkgs.nixlore.dev>
References: <70160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70160#issuecomment-538743335
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thedavidmeister please give me detailed information about the setup on which you're having trouble scanning. As stated, I was able to scan both with utsushi and and xsane, so your feedback surprises me a little.

I did it like this 
`configuration.nix`:
```
{
  nixpkgs.config = {
    packageOverrides = super: let self = super.pkgs; in {
      current = (import /* insert absolute path to checkout of my branch, ending with `/nixpkgs` */ {
        config = config.nixpkgs.config;
      });
    };
  };
# ...
  hardware.sane = {
    enable = true;
    extraBackends = with pkgs; [ current.utsushi ];
  };
# ...
  environment.systemPackages = with pkgs; [ xsane ];
}
```
The scanner that I was using is the integrated scanner of an `Epson ET-3750`.
So, how what exactly did you do what ultimately failed?

Edit:
Using  69b5239 I'm still able to scan both using `utsushi` and `xsane`. Please note: I have to disconnect the USB cable when switching from one software to the other, otherwise the scanner is not recognized by the other software. Furthermore, after the rebuild, a logout is necessary for `sane` to work, as `sane` uses Environment variables to specify which configuration to use, and those happen to be only reloaded on login.
