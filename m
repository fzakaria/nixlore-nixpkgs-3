From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Fri, 06 Dec 2019 07:48:31 +0000
Message-ID: <73804.c562469900@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-562469900
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved with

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

I just removed xserver since that was to test it. But since I don't have physical monitors and no other way to debug this it doesn't matter anymore. The nvidia-persistenced solves the original problem.
