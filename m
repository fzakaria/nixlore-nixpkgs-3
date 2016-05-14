From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.6.2 -> 1.7.3
Date: Sat, 14 May 2016 20:53:07 +0000
Message-ID: <15459.c219251022@nixpkgs.nixlore.dev>
In-Reply-To: <15459@nixpkgs.nixlore.dev>
References: <15459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15459#issuecomment-219251022
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have applied the patch on my local copy of the master branch of the `nixpkgs` repository, built with the command

```
$ nix-build --option build-use-chroot true -K -A atom
```

and run with

```
$ result/bin/atom pkgs/applications/editors/atom/default.nix
```

![atom-1 7 3 screenshot](https://cloud.githubusercontent.com/assets/1217934/15270624/88eec9b6-19fc-11e6-80b4-3608ea9520d4.png)

It also works when I add a package overriding in the system configuration so that the new version is installed globally:

``` Nix
  nixpkgs.config.packageOverrides = pkgs: rec {
    # ...
    atom = pkgs.callPackage /alt/nixpkgs/pkgs/applications/editors/atom {};
  };

  environment.systemPackages = with pkgs; [
    atom
    # ...
  ];
```

and rebuild the system with:

```
# nixos-rebuild switch
```

and run with

```
$ atom pkgs/applications/editors/atom/default.nix
```

I am using `nixos-16.09pre83100.25e3c09`.
