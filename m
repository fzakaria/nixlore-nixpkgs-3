From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Sun, 12 Nov 2017 03:34:08 +0000
Message-ID: <30551.c343711014@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-343711014
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


[strace.txt](https://github.com/NixOS/nixpkgs/files/1464346/strace.txt)
When I run

    % PATH=$(sed 's#/run/current-system/sw/bin:##' <<<"$PATH") sudo strace VirtualBox

I get the output in the attached file.

I have `virtualisation.virtualbox.host.enable = true` in `/etc/nixos/configuration.nix`.

The output of

    % which virtualbox

is

    /run/wrappers/bin/VirtualBox
