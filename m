From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start Dropbox due to missing libXert
Date: Fri, 29 Sep 2017 17:28:55 +0000
Message-ID: <15356.c333188023@nixpkgs.nixlore.dev>
In-Reply-To: <15356@nixpkgs.nixlore.dev>
References: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-333188023
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still failing to work reliably, but here's a FHS user env for running the binary:

```
nix-shell -p 'buildFHSUserEnv { name = "dropbox-env"; targetPkgs = pkgs: with pkgs; with xlibs; [ zlib glib libXrender libXfixes libXdamage libXcomposite libXext libX11 gcc dbus libxml2 libxslt libXxf86vm libxcb strace libSM libICE fontconfig freetype ]; runScript = "$HOME/.dropbox-dist/dropboxd"; }' --run 'dropbox-env'
```
