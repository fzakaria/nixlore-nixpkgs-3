From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sat, 27 Aug 2016 22:11:26 +0000
Message-ID: <18038.c242943703@nixpkgs.nixlore.dev>
In-Reply-To: <18038@nixpkgs.nixlore.dev>
References: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038#issuecomment-242943703
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your base image is empty. You have no /etc/hosts or /etc/nsswitch.conf which are probably required for that code.

I recommend using an Alpine base image with nsswitch, like so:

https://github.com/purefn/hiplambda/blob/master/deploy/docker.nix
