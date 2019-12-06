From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add an option for NVIDA GPU headless mode, i.e. nvidia-persistenced
Date: Fri, 06 Dec 2019 13:06:17 +0000
Message-ID: <75099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75099
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described here https://github.com/NixOS/nixpkgs/issues/73804 it would be useful to add an option in `hardware.nvidia` to add a systemd entry which forces GPU's to always be online even in headless systems.

Here is what the extracted systemd service would look like (taken from https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-562469900)

```
systemd.services."nvidia-persistenced" = {
  description = "NVIDIA Persistence Daemon";
  wantedBy = [ "multi-user.target" ];
  serviceConfig = {
    Type = "forking";
    Restart = "always";
    PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
    ExecStart = "${pkgs.linuxPackages.nvidia_x11.persistenced}/bin/nvidia-persistenced --verbose";
    ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75099
