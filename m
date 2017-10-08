From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: infinite recursion
Date: Sun, 08 Oct 2017 13:24:43 +0000
Message-ID: <30190.c335006421@nixpkgs.nixlore.dev>
In-Reply-To: <30190@nixpkgs.nixlore.dev>
References: <30190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30190#issuecomment-335006421
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been thinking about this for quite a while now and paul & me just discovered this solution:

# possible solution 4

we create a `default.nix` inside `reverse-proxy/reverse-proxy-config-tests2` which contains:
```
{  config, pkgs, lib, ... }:
with lib;

{

  # import config files (nixcloud.io specific for reverse proxy configuration)  
  # use the nix module system to have type validation and inherit meaningful default values for options which are not set explicitly
  config = {
  };

  imports =
  let
    cDir = builtins.toPath (./config);

    filesToLoad = attrNames (filterAttrs (k: v: v == "regular") (builtins.readDir cDir));
    configsFromPath = map (el: (cDir + ("/" + el) )) filesToLoad;
    toModule = x: ({ config, pkgs, lib, ... }: {
      options = {};
      config.nixcloud.reverse-proxy.extraMappings = x;
    });
  in
    fold (el: c: c ++ [(toModule (import el))]) [  ] configsFromPath;
}
```
and call it like that:
```
  machine = { pkgs, lib, ... }: {
    nix.nixPath = [ "nixpkgs=${<nixpkgs>}" "nixos-config=/etc/nixos/configuration.nix" ];
    nix.binaryCaches = lib.mkForce [];
    nixcloud.reverse-proxy.enable = true;
    imports = [ ../reverse-proxy/reverse-proxy-config-tests2  ];

    # Needed so that we have all dependencies available for building the
    # container config within the VM.
    virtualisation.pathsInNixDB = let
      emptyClosure = (import <nixpkgs/nixos/lib/eval-config.nix> {
        modules = lib.singleton { boot.isContainer = true; };
      }).config.system.build.toplevel;
    in [ pkgs.stdenv emptyClosure ];
  };
```
# problem

updating the `default.nix` are now stateful as the code updates to `default.nix` need to be copied into the directory with the config(s) we are about to load.

that said, we pick this solution as it does not require a environment variable, let's us change the include path dynamically and just requires another `imports [ ]` in the main `configuration.nix`.
