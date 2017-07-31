From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Mon, 31 Jul 2017 03:55:11 +0000
Message-ID: <25610.c318961252@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-318961252
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg sorry for the delay! You're right about user services, I wasn't thinking of that. Regardless, here's the relevant portion of my `configuration.nix`:
```
environment.systemPackages = with pkgs; [
  keybase
  keybase-gui
  kbfs
];

services.kbfs = {
  enable = true;
  mountPoint = "/keybase";
};
```

The problem I'm having is that neither `keybase.service` nor `kbfs.service` actually start when I log in.
