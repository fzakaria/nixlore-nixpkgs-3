From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug report instructions are flawed
Date: Thu, 09 Jun 2016 08:30:44 +0000
Message-ID: <16081.c224831998@nixpkgs.nixlore.dev>
In-Reply-To: <16081@nixpkgs.nixlore.dev>
References: <16081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16081#issuecomment-224831998
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After you installed Nix, there was a message to source `~/.nix-profile/etc/profile.d/nix.sh`. Did you do it?

Nix installer adds this to ~/.bash_profile
```
if [ -e /home/ec2-user/.nix-profile/etc/profile.d/nix.sh ]; then . /home/ec2-user/.nix-profile/etc/profile.d/nix.sh; fi # added by Nix installer
```
which in result sets $NIX_PATH
```
if [ -n "$HOME" ]; then
    # Append ~/.nix-defexpr/channels/nixpkgs to $NIX_PATH so that
    # <nixpkgs> paths work when the user has fetched the Nixpkgs
    # channel.
    export NIX_PATH=${NIX_PATH:+$NIX_PATH:}nixpkgs=$HOME/.nix-defexpr/channels/nixpkgs
```
This is at least for me.
