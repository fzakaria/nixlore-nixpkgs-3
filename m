From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env and nixpkgs/config.nix matches no derivations
Date: Thu, 04 May 2017 05:52:04 +0000
Message-ID: <25474.c299101774@nixpkgs.nixlore.dev>
In-Reply-To: <25474@nixpkgs.nixlore.dev>
References: <25474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25474#issuecomment-299101774
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work... To recap: I'm trying to create a user profile of programs to install.
```
$ cat ~/.config/nixpkgs/config.nix 
# nix-env -i all                

with import <nixpkgs> {};

{
    allowUnfree = true;

    packageOverrides = pkgs: rec {
        foo = pkgs.foo.override {
            packages = [
                vlc
            ];
        };
    };
}

$ nix-env -i pkgs.foo
error: attribute â€˜fooâ€™ missing, at /home/nawal/.config/nixpkgs/config.nix:9:15
```
