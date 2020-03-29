From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Sun, 29 Mar 2020 21:45:05 +0000
Message-ID: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On 19.09 the opengl/graphics libraries populate the LD_LIBRARY_PATH. When setting the appropriate configuration to replicate this behavior in 20.03, nvidia-docker fails to initialize cuda.

**Steps to replicate**

```
~/Repositories
❯ echo $LD_LIBRARY_PATH 
/run/opengl-driver/lib:/run/opengl-driver-32/lib   

~/Repositories 
❯ ls /run/opengl-driver/lib/libnvidia-ml.so 
/run/opengl-driver/lib/libnvidia-ml.so   

~/Repositories
❯ docker run --gpus all nvidia/cuda:10.0-base nvidia-smi 
NVIDIA-SMI couldn't find libnvidia-ml.so library in your system. Please make sure that 
the NVIDIA Display Driver is properly installed and present in your system. Please also
try adding directory that contains libnvidia-ml.so to your system PATH.
```

Pertinent section of configuration.nix
```
  services.xserver.videoDrivers = [ "nvidia" ];
  # services.xserver.startDbusSession = false;
  # services.dbus.socketActivated = true;
  
  # Enable OpenGL
  hardware.opengl = {
	enable = true;
        driSupport32Bit = true;
        setLdLibraryPath = true;
    };

  # Enable Docker
  virtualisation.docker = {
	enable = true;
	enableNvidia = true;
    };

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83713
