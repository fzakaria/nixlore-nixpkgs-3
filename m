From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium WideVine plugin fails to fetch Chrome Dependency
Date: Thu, 12 Jan 2017 12:17:11 +0000
Message-ID: <21833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21833
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rebuilding chromium with the WideVine plugin fails to build due to missing chrome dependency:
                                                          
    curl: (22) The requested URL returned error: 404
    error: cannot download google-chrome-stable_54.0.2840.90-1_amd64.deb from any mirror 

### Steps to reproduce

`nixos-rebuild` this:

    { config, pkgs, ... }: 
    
    {
        system.stateVersion = "16.09";
        environment.systemPackages = [ pkgs.chromium ];
        nixpkgs.config.chromium.enableWideVine = true;
    }

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21833
