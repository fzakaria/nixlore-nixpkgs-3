From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Fri, 30 Oct 2015 12:40:58 +0000
Message-ID: <10716.c152513110@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-152513110
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround in the user-environment it helps to use the following in the ~/.nixpkgs/config.nix file

``` nix
{
 packageOverrides = pkgs: rec {
   busybox = pkgs.busybox.override {
     extraConfig = ''
       CONFIG_INSTALL_APPLET_DONT y
       CONFIG_INSTALL_APPLET_SYMLINKS n
     '';
   };
 };
}
```
