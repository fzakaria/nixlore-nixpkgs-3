From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jython and yed expressions break with jre = oraclejre8
Date: Fri, 11 Sep 2015 03:15:33 +0000
Message-ID: <9786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9786
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my config.nix I have:

``` nix
{
  allowUnfree = true;
  packageOverrides = pkgs: with pkgs; rec {
    jdk = oraclejdk8;
    jre = oraclejre8;
  };
}
```

And if I want to do anything, I get this an error:

```
$ nix-env -qaP
error: attribute ‘platforms’ missing, at /nix/store/wzp6bj5fcr07s37ncp61jznvf0s0pav0-nixos-15.09.308.2734724/nixos/pkgs/development/interpreters/jython/default.nix:27:17
(use ‘--show-trace’ to show detailed location information)
```

I have to remove the jython and yed attributes to make things work:

``` nix
{
  allowUnfree = true;
  packageOverrides = pkgs: with pkgs; rec {
    jdk = oraclejdk8;
    jre = oraclejre8;

    jython = null;
    yed = null;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9786
