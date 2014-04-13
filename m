From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nsd: add package and service version 4.0.3
Date: Sun, 13 Apr 2014 18:54:35 +0000
Message-ID: <2240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2240
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What this patch does:
1. Add a package for NSD. An authoritative DNS server.
2. Add a service module for NixOS:
   The service's options should completely cover all configuration options the native NSD config file provides and replaces NSD's pattern mechanism by the possibility of cascading zone configurations. The service will run in a minimal chrooted environment by default. All defined passwords & certificates won't be stored in the actual config file nor somewhere in the nix store. Distributed/VM builds work.

Where I need some help:
A thing I could not accomplish is to just enable the compile-time options which are needed by the service configuration. I have tried to overwrite the according nixpkgs.config options in line 696 of [1](nixos/modules/services/networking/nsd.nix) but I guess this does not work because of the order packages are called. Other things I have tried like querying the service config from the NSD package file didn't work either. Maybe someone could point me into the right direction this would be neat for many other packages too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2240
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
