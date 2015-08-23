From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 23 Aug 2015 21:04:33 +0000
Message-ID: <9250.c133937691@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-133937691
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I haven't had the time read everything, so I hope I'm not saying something silly, or something already suggested.)

Is it planned to be able to hook into user environments from /etc/nixos/configuration.nix?

I'm thinking that if "~/.nixup/profile.nix" contains
```
{ config, pkgs, ... }:
{
  user.packages = with pkgs; [ vim firefox thunderbird ];
}
```
then a similar option can exist in /etc/nixos/configuration.nix (options gets merged):
```
{ config, pkgs, ... }:
{
  users.extraUsers.<name>.packages = with pkgs; [ vim firefox thunderbird ];
}
```
Basically, options in "~/.nixup/profile.nix" can be rooted in configuration.nix at "users.extraUsers.<name>.*" (or something like it).
