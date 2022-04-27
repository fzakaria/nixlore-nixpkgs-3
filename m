From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Wed, 27 Apr 2022 11:04:56 +0000
Message-ID: <55191.c1110868537@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-1110868537
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm unfortunately specifying `LD_LIBRARY_PATH` doesn't seem to work for me
```
  programs.firejail = {
    enable = true;
    wrappedBinaries = {
      librewolf = {
        executable = "${lib.getBin pkgs.librewolf}/bin/librewolf";
        profile = "${pkgs.firejail}/etc/firejail/librewolf.profile";
        extraArgs = [
          # Required for U2F USB stick
          "--ignore=private-dev"
          # Enforce dark mode
          "--env=GTK_THEME=Adwaita:dark"
          # Required to get WebGL to work
          "--env=LD_LIBRARY_PATH=/nix/store/mwk5yih4kyyjpxpqa06n0f7fih3r3gwv-opengl-drivers/lib"
        ];
      };
    };
  };
``` 
OpenGL is still broken inside Firejail :(
