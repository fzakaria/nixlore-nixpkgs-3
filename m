From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to run 64 bit programs with wine?
Date: Sun, 18 Nov 2018 18:45:27 +0000
Message-ID: <50615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50615
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
problem:
 wine: WINEARCH set to win64 but '/root/.wine64' is a 32-bit installation.


my service: 
```nix
systemd.services.dzServer = {
     
      after = [ "dzServerInit.service" ];
      description = "DayZServer";
      restartIfChanged  = true;
      environment = {WINEARCH = "win64"; WINEPREFIX = "/root/.wine64"; };
       
      serviceConfig  = {        
   
          ExecStart = "${pkgs.xvfb_run }/bin/xvfb-run --auto-servernum --server-args='-screen 0 640x480x24:32' ${pkgs.wine}/bin/wine ${cfg.varPath}/DayZServer_x64.exe ${cfg.profilePath}/dzServer.cfg -port=${cfg.port} -BEpath=battleye -profiles=${cfg.profilePath} -dologs -netlog -adminlog -enDebugPlayerPositions=1";
          WorkingDirectory ="${cfg.varPath}";
          Restart = "always";
      };
    };
```

tried in my main nix config also: 
```
nixpkgs.config.packageOverrides = pkgs: {
        wine = pkgs.wine.override {         
          wineRelease = "staging"; # "stable", "unstable", "staging"
          wineBuild  = "wine64"; # "wine32", "wine64", "wineWow" };
      };
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50615
