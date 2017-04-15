From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Sat, 15 Apr 2017 03:13:38 +0000
Message-ID: <18355.c294268490@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-294268490
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this while trying to learn how to define bind mounts in an imperative container.  I tried looking at @johbo's commits, but I'm new to Nix and it's all gibberish to me at this point.

I want to mention a concern that @johbo's commits may or may not take into account (if it even should).  I noticed that I'm editing settings for my imperative container in `/var/lib/containers/<name>/etc/nixos/configuration.nix`, and this file appears to be inside the container.  If bindMounts and such are specified in this config file, is there no concern that a compromised container might edit the `configuration.nix`, change the bindMounts, and trigger a restart of the container by killing all processes, and gain access to portions of the filesystem that should never have been accessible?

Declarative containers, on the other hand, do not have a `/var/lib/containers/<name>/etc/nixos/configuration.nix`, AFAICT, and if the settings aren't exposed inside the container in a writable fashion, I find this preferable.

Perhaps dropping privileges inside the container is sufficient (I still need to determine how this is achieved), or perhaps Nix is so awesome it already handles this, but if configuring bindMounts inside a container is the direction this solution is heading, consider moving the `configuration.nix` outside the container (or lock down writes even from root) as you move forward.
