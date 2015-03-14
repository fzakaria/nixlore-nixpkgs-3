From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg compatibility issues with password-store
Date: Sat, 14 Mar 2015 15:20:39 +0000
Message-ID: <6808.c80530464@nixpkgs.nixlore.dev>
In-Reply-To: <6808@nixpkgs.nixlore.dev>
References: <6808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6808#issuecomment-80530464
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference and completeness:

If one wants to have the override globally, add this as `pass` package to your `systemPackages`:

``` nix
let
    pass = pkgs: pkgs.pass.override { gnupg = pkgs.gnupg21; }; # or your gnupg version
in
environment.systemPackages = [
    # ...
    (pass pkgs)
];
```
