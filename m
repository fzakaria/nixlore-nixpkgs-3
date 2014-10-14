From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Tue, 14 Oct 2014 03:10:08 +0000
Message-ID: <4493.c58984720@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58984720
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer do it entirely in `config.nix`, like:
```
  allowUnfree = true;

  pkgs.modules = [
    <nixpkgs/pkgs/modules/xterm.nix>
    ./modules/vim
  ];

  pkgs.xterm = {
    background = "black";
    foreground = "grey";
    faceName = "terminus";
    faceSize = 12;
  };
```
then `nix-env -iA nixpkgs.xterm` should just install the configured/wrapped version of xterm.

nixpkgs could provide sensiable default configurations for apps and profiles, overrided by user.
by `profiles`, I mean shareable configurations like icons, gio modules, gtk theme, etc.

related: #3990, #4369
