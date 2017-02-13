From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: infinite recursion with lib.mapAttrsToList
Date: Mon, 13 Feb 2017 00:35:15 +0000
Message-ID: <22625.c279269488@nixpkgs.nixlore.dev>
In-Reply-To: <22625@nixpkgs.nixlore.dev>
References: <22625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22625#issuecomment-279269488
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aszlig provided the clue:
the `example 5` just uses and changes the `config` and this leads to `infinite recursion`

```
{ config, options, lib, pkgs, ... }:

with lib; 

let
  mergeListToAttrs = fold (c: el: recursiveUpdate el c) {};
  cfg = config.services.nextcloud;
in

{
 options = {
    services.nextcloud = {
      networks = mkOption {
        default = {};
#         type = types.loaOf types.submodule;
        options = {
          name = mkOption {
            default = "";
            type = types.str;
          };
        };
      };
      enable = mkOption {
        default = true;
        type=types.bool;
        description = ''
          Whether to enable the cntlm, which start a local proxy.
        '';
      };
    };
  };

# example 1 - works
#   config = { 
#     systemd.services = {
#       bar = {
#           wantedBy      = [ "multi-user.target" ];
#           after         = [ "" ];
#       };
#       foo = {
#           wantedBy      = [ "multi-user.target" ];
#           after         = [ "" ];
#       };
#     };
#   };



# example 2 - works   
#   config = {
#     systemd.services = lib.flip lib.mapAttrs cfg.networks (network: data:
#       {
#           wantedBy      = [ "multi-user.target" ];
#           after         = [ "network.target" ];
#           serviceConfig = {
#             ExecStart = "";
#             ExecReload  = "";
#             Restart = "always";
#             RestartSec = "10s";
#             StartLimitInterval = "1min";
#         };
#       }
#     );
#   };


# example 3 - works       
#   config = {
#     systemd.services = flip mapAttrs' cfg.networks (network: data: nameValuePair
#       ("tinc.${network}")
#       ({
#             wantedBy      = [ "multi-user.target" ];
#             after         = [ "network.target" ];
#             serviceConfig = {
#               ExecStart = "";
#               ExecReload  = "";
#               Restart = "always";
#               RestartSec = "10s";
#               StartLimitInterval = "1min";
#             };
#         })
#       );
#   };

# example 4 - works    
#     config = 
#       mergeListToAttrs (
#         [
#           { systemd.services.a = {
#             wantedBy      = [ "multi-user.target" ];
#             after         = [ "network.target" ];
#             serviceConfig = {
#               ExecStart = "";
#               ExecReload  = "";
#               Restart = "always";
#               RestartSec = "10s";
#               StartLimitInterval = "1min";
#             };
#           };
#           }
#           {
#           systemd.services.b = {
#             wantedBy      = [ "multi-user.target" ];
#             after         = [ "network.target" ];
#             serviceConfig = {
#               ExecStart = "";
#               ExecReload  = "";
#               Restart = "always";
#               RestartSec = "10s";
#               StartLimitInterval = "1min";
#             };
#           };
#           }
#         ]); 

# example 5 - fails!
# XXXXXXXX the failing function XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
    config = 
      mergeListToAttrs (
        lib.flip lib.mapAttrsToList cfg.networks (wsName: wsConfig: {
          systemd.services.${wsName} = {
            wantedBy      = [ "multi-user.target" ];
            after         = [ "network.target" ];
            serviceConfig = {
              ExecStart = "";
              ExecReload  = "";
              Restart = "always";
              RestartSec = "10s";
              StartLimitInterval = "1min";
            };
          };
        })
      ); 

}
```
