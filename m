From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Wed, 20 Nov 2019 13:39:00 +0000
Message-ID: <73332.c556007112@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-556007112
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it seems that having
```
programs.gnupg.agent.enable = true;
```
in `configuration.nix` and
```
services.gpg-agent = {                                                
  enable = true;                                                                                                 
  extraConfig = "pinentry-program ${pkgs.pinentry-gtk2}/bin/pinentry";
};
```
in `home.nix` and then running
```
gpgconf --reload gpg-agent 
```
does the trick.
