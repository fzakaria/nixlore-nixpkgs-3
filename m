From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Fri, 10 Feb 2017 23:30:00 +0000
Message-ID: <21543.c279094744@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-279094744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiderbit: Try adding this to /etc/nixos/configuration.nix:

```
  environment.systemPackages = with pkgs; [
    (let
       oldpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-16.03.tar.gz) {};
     in
       oldpkgs.pythonPackages.flexget
    )
  ];
```

(Or find a more suitable tarball version.)
