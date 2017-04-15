From: "c0c0n3" <c0c0n3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Sat, 15 Apr 2017 18:33:53 +0000
Message-ID: <24570.c294310493@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-294310493
X-GitHub-Login: c0c0n3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar thank you so much for taking the time to look into this, much appreciated! 
If I got it right, you're suggesting I should rewrite the initial code snippet I posted as

    { config, lib, pkgs, ... }:
    with lib;

    let
      myUsers.sillyb = {
        isNormalUser = true;
        home = "/home/sillyb";  # note hardcoding of value
      };
    in 
    {
      imports = [ /etc/nixos/hardware-configuration.nix ];

      # Create a user.
      users.users = myUsers;

      # Try to dynamically generate mount points for the above user given a
      # list of directory names.
      fileSystems = let
        # Inputs.
        dirNames = [ "d1" "d2" ];

        # Helper function to make a mount point attribute out of a directory
        # name. Mounting each directory in our user's home.
        mountRoot = myUsers.sillyb.home;
        mount = d: {
          "${mountRoot}/${d}" = {
            fsType = "vboxsf";
            device = "${d}";
          };
        };
      in
        # Generated mount points.
        foldl (ms: d: ms // (mount d)) {} dirNames;
    }

This would work but like I said, I wish I didn't have to hardcode the user's home, uid, and gid. Rather I'd like to use the values NixOS generates for those props. So is this really a chicken-and-egg problem? Then I guess it was my bad idea to use computed values (i.e. home, uid, etc.) because doing so may introduce circular dependencies?
