From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 21 Mar 2015 16:43:34 +0000
Message-ID: <6899.c84388947@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-84388947
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct syntax is

```
environment.systemPackages = [
    pkgs.firefox
    pkgs.chromium
    pkgs.mendeley
    pkgs.spotify
    pkgs.vlc
    pkgs.openttd
  ] ++ filter isDerivation (builtins.attrValues kdeApps_stable);
```

Nix is a functional language, so you cannot modify values after they are set. Instead, this concatenates the two lists of packages, your own and the list in `kdeApps_stable`, and then sets `environment.systemPackages` to the concatenation. By the way, we can abbreviate this somewhat using `with`:

```
environment.systemPackages = with pkgs; [
    firefox
    chromium
    mendeley
    spotify
    vlc
    openttd
  ] ++ filter isDerivation (builtins.attrValues kdeApps_stable);
```
