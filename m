From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package does not help me run jenkins
Date: Sun, 27 Dec 2026 14:11:42 +0000
Message-ID: <246780.c8122296377@nixpkgs.nixlore.dev>
In-Reply-To: <246780@nixpkgs.nixlore.dev>
References: <246780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246780#issuecomment-8122296377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Homebrew prints a helpful command that can be run:
>
> Or, if you don't want/need a background service you can just run:
>  /opt/homebrew/opt/jenkins/bin/jenkins --httpListenAddress=127.0.0.1 --httpPort=8080

I don't understand what program should print that. It seems out of scope to me: nixpkgs only packages upstream software, and NixOS (already) has a module to run jenkins as a service.

If that message was a part of the derivation build log, normal users would not see it. If it is something Nix should print when you "install" the package, then that's a general (non-jenkins specific) change that must happen in https://github.com/nixos/nix/.

Btw, there is a new thing in nixpkgs called "modular services", where a reusable/generic service definition can be associated with the package, and be consumed by NixOS/home-manager/others. Here's some resources about it:

* https://nixos.org/manual/nixos/unstable/#modular-services
* https://github.com/NixOS/nixpkgs/issues/428084

Closing this.
