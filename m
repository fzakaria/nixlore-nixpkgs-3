From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse SDK doesn't contain JUnit anymore
Date: Fri, 06 Nov 2015 14:11:53 +0000
Message-ID: <10844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10844
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I install Eclipse on my system:
``` nix
eclipse =
  let plugins =
    callPackage <nixpkgs/pkgs/applications/editors/eclipse/plugins.nix> {};
  in
    (eclipses.eclipseWithPlugins {
             eclipse = eclipses.eclipse_sdk_45;
             plugins = [plugins.eclemma];
     });
```
Everything was fine until Eclipse started to not have JUnit anymore embedded:
1. when adding a library to a project, JUnit does not appear anymore
2. the JUnit view does not exist anymore

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10844
