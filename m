From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thefuck: move init scripts to `programs.*.interactiveShellInit`
Date: Thu, 21 Jun 2018 23:35:00 +0000
Message-ID: <42356.c399275483@nixpkgs.nixlore.dev>
In-Reply-To: <42356@nixpkgs.nixlore.dev>
References: <42356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42356#issuecomment-399275483
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked inside a VM with the following configuration:

``` nix
{
  test = {
    users.extraUsers.vm = {
      initialPassword = "vm";
      extraGroups = [ "wheel" ];
    };

    programs = {
      fish.enable = true;
      zsh.enable = true;
      thefuck.enable = true;
    };
  };
}
```
