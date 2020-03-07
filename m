From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wdisplays
Date: Sat, 07 Mar 2020 08:48:41 +0000
Message-ID: <81825.c596063035@nixpkgs.nixlore.dev>
In-Reply-To: <81825@nixpkgs.nixlore.dev>
References: <81825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81825#issuecomment-596063035
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already part of `nixpkgs-unstable`, will appear in 20.03 (1bf0d4444ca2687fb4fd4c45c50fae519a576275).

In case you want it now (and are on 19.09), you can install it like this:

``` nix
{
  environment.systemPackages = [ # home.packages would work as well
    (import /path/to/nixpkgs-unstable {}).wdisplays # instead of a path you can also fetch a nixos-unstable rev using `builtins.fetchTarball` here
  ];
}
```
