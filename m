From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Sat, 06 May 2017 21:11:50 +0000
Message-ID: <25470.c299666227@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299666227
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I make this work in the meanwhile? Can't use `virtmanager` otherwise. I'm trying the following:

```nix
nixpkgs.config = {
  packageOverrides = pkgs: rec {
    pythonPackages = pkgs.pythonPackages // {
      os-testr = pkgs.callPackage /latest-nixpkgs-master/pkgs/development/python-modules/os-testr { };
    };
  };
};
```

But `NIXPKGS_ALLOW_BROKEN=1 nixos-rebuild switch` still tries building `os-testr` 0.4.2, instead of master's 0.8.1. Am I overriding it wrong?
