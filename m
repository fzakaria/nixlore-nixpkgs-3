From: "abangser" <abangser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop entry won't open bluejeans
Date: Fri, 01 May 2020 22:26:40 +0000
Message-ID: <86498.c622592632@nixpkgs.nixlore.dev>
In-Reply-To: <86498@nixpkgs.nixlore.dev>
References: <86498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86498#issuecomment-622592632
X-GitHub-Login: abangser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly! It successfully loads the app and asks for login. But the login does not launch the google SSO browser page (as it does on my ubuntu machine). 

One thing I noticed in that command is the UNFREE bit. I mistakenly left out this bit of my config that I shared earlier in the issue:
```
    nixpkgs.config = {
      allowUnfree = true;

      packageOverrides = pkgs: {
        nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
          inherit pkgs;
        };
      };
    };
```

But it is a VERY early days config so if it helps this is the file: https://github.com/abangser/machine_setup/blob/master/configuration.nix
