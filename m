From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.httpd: Improve virtualHosts and subservices.
Date: Mon, 23 Mar 2015 21:53:57 +0000
Message-ID: <6960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6960
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `services.httpd` is complex and messy.  The biggest problem is that `subservices` are lazily added based on an attribute set which name which sub-services should be available.  This forbid the generation of any documentation for the subservices.  Users should be able to figure out their configuration from the manual without looking at the sources nor reading some wiki page (https://nixos.org/wiki/MediaWiki).

A long time ago, I already started to work on this issue (https://github.com/NixOS/nixos/compare/httpd-services), and failed at making a system which was easy enough to manipulate for somebody who does not know anything about NixOS module system.  I also failed at making it backward compatible, but I think this last idea is just a dead-end.

Now that more persons are looking at the multi-instances issues — which is the case of `virtualHosts` and `subservices` — I think I might have found a better way to address the user experience of module system users.

The idea is to remove the need for the per-server-options file, and automatically alias options which are useful inside the `virtualHosts` submodule (which was done manually in my previous attempt).  The second is to use `mkAliasDefinitions` to forward options definitions from the submodule into the parent module (while paying attention to keep the locations from the submodule).

To do so, we should duplicate `services.httpd` and create a new service, such as `services.apache` or `services.httpd_v2`, which would first be experimental, and then move as the only way to use it while we gradually get rid of current implementation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6960
