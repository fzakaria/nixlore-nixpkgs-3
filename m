From: "rand-net" <rand-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing permission error
Date: Mon, 14 Jan 2019 10:14:33 +0000
Message-ID: <53932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53932
X-GitHub-Login: rand-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
* syncthing service starts but there is an issue with the permissions
  
 services.autofs.enable = true;
   services.syncthing.enable = true;
   services.syncthing.openDefaultPorts = true;
   services.syncthing.systemService = true;
   services.syncthing.user = "$$$";
  services.syncthing.group = "wheel";
  services.syncthing.dataDir = "/home/$$$/syncthing"

* Upon building the above configuration, it throws error on starting the syncthing service.
* If I comment the following lines about user, group and dataDir, then the service starts, but there is permission error upon creating a new folder

   services.syncthing.user = "$$$";
  services.syncthing.group = "wheel";
  services.syncthing.dataDir = "/home/$$$/syncthing"
  

### Steps to reproduce

* start syncthing service
* check permission upon creating a folder in synching web ui

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53932
