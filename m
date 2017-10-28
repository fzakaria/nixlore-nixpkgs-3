From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring St in /etc/nixos/configuration.nix
Date: Sat, 28 Oct 2017 23:24:08 +0000
Message-ID: <23200.c340226376@nixpkgs.nixlore.dev>
In-Reply-To: <23200@nixpkgs.nixlore.dev>
References: <23200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23200#issuecomment-340226376
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it's working with
```
environment.systemPackages = with pkgs; [
  (st.override { conf = builtins.readFile ./st-config.h; })
];
```
nixos-version: 17.09.1880.ac2bb5684c (Hummingbird)
