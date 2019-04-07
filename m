From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ghidra: improvements
Date: Sun, 07 Apr 2019 01:43:52 +0000
Message-ID: <58453.c480551471@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453#issuecomment-480551471
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example (dump) of how I'm currently using it:
```nix
with (import ./nixpkgs.nix); #pinning

let
  gh_path = /home/path/to/another-attempt.nix;
  plugin_path = ./plugin.nix;

  #just consume the args, the original isnt an overlay (doesnt need to reference self/super
  mkOverlay = set: self: super: set;

  overrides = mkOverlay { MyPlugin = (import plugin_path); };
  ghidraPlugins = (callPackage gh_path { inherit overrides; });

  ghidra = (ghidraPlugins.withPlugins (p: with p; [ ghidra-scala-loader MyPlugin ]));
  eclipse = eclipses.eclipseWithPlugins { eclipse = eclipses.eclipse-java; plugins = [ ghidra.ghidraDev ]; };
in
  (symlinkJoin {
    name = "shell";
    buildInputs = [
      ghidra
      eclipse
      ];
    paths = [
      ghidra
      eclipse
      ];
    }) // { inherit ghidra; }
```
