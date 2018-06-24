From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to change the location of the Xorg authority file
Date: Sun, 24 Jun 2018 20:45:35 +0000
Message-ID: <15110.c399786374@nixpkgs.nixlore.dev>
In-Reply-To: <15110@nixpkgs.nixlore.dev>
References: <15110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15110#issuecomment-399786374
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, setting XAUTHORITY to something still doesn't really work.
I tried with this and couldn't even log into X:
```nix
{
  environment.variables.XAUTHORITY= "$HOME/.config/x/auth";
  environment.shellInit = ''
    mkdir -p $HOME/.config/x
  '';
}
```
