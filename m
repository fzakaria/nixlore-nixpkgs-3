From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silently ignored networking.nameservers setting
Date: Sun, 10 Sep 2017 13:27:31 +0000
Message-ID: <29202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29202
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When a user enables the services.bind, services.unbound, dnsmasq.resolveLocalQueries, the nixos/.../networking.nix code decides to configure 127.0.0.1 as nameserver in /etc/resolv.conf. So far, that's good.

The problem is when a user specifies a networking.nameserver entry in /etc/nixos/configuration, the user expects this entry to be set in the resolver.

However, the user's setting gets ignored and the resolver points to 127.0.0.1.

I ran into this because I run a bind server as master and want to direct local DNS queries to an external server.

I have made a patch to throw an assertion at build time to warn the user.

### Steps to reproduce

> configuration.nix:
>    networking.nameservers = [ 2001:db8::1 ];
>    services.bind.enable = **false**;
> $ nixos-rebuild test
> $ grep nameserver /etc/resolv.conf
> returns -> nameserver **2001:db8::1**
> 
> change configuration.nix:
>   networking.nameservers = [ 2001:db8::1 ];
>   services.bind.enable = **true**;
> $ nixos-rebuild test
> $ grep nameserver /etc/resolv.conf
> returns -> nameserver **127.0.0.1**

## Technical details

* System: nixos-version 17.03.1813.13b0e47ed6 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29202
