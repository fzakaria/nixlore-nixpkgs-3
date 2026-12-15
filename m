From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] pantheon.xdg-desktop-portal-pantheon: 8.2.0-unstable-2026-06-04 -> 8.3.0
Date: Tue, 15 Dec 2026 18:39:37 +0000
Message-ID: <602359.c7745805761@nixpkgs.nixlore.dev>
In-Reply-To: <602359@nixpkgs.nixlore.dev>
References: <602359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602359#issuecomment-7745805761
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215183937.zx7iH-ULy7zjwQ1HDFfhxDLhflkL3bYboIQtp9Uj8cQ@z>

Thanks! Have been running essentially this bump on my 26.11 system for the last few days, via an overlay:

```nix
    (final: prev: {                                                                                                      
      pantheon = prev.pantheon.overrideScope (                                                                           
        gfinal: gprev: {                                                                                                 
          xdg-desktop-portal-pantheon = gprev.xdg-desktop-portal-pantheon.overrideAttrs (                                
            oa:                                                                                                          
            # https://github.com/elementary/portals/commit/e66361bfe62c4a44b8909c19a36cfc3e4aa6c4d2                      
            lib.optionalAttrs (lib.strings.versionOlder oa.version "8.3.0") {                                            
              version = "8.3.0";                                                                                         
              src = final.fetchFromGitHub {                                                                              
                owner = "elementary";                                                                                    
                repo = "portals";                                                                                        
                tag = "8.3.0";                                                                                           
                hash = "sha256-V6Y2pFZ6fFU4NAqj8xEP7tw9MhjWycjMx/6rLTPQGbk=";                                            
              };                                                                                                         
            }                                                                                                            
          );                                                                                                             
        }                                                                                                                
      );                                                                                                                 
    })                                                                                                                   
```

After an initial hickup where it crash-looped for abit after starting the user session and my monitor refresh rate got reset, it's been running fine. Has fixed screencasting to Discord & Kooha.
