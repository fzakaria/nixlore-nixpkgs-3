From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix missing glx with nvidia_x11 (proprietary non-legacy driver)
Date: Sat, 21 Mar 2015 15:27:03 +0000
Message-ID: <6920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6920
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable channel this fixes this problem with missing GLX (taken from /var/log/X.0.log):

```
[     2.822] (EE) NVIDIA(0): Failed to initialize the GLX module; please check in your X
[     2.822] (EE) NVIDIA(0):     log file that the GLX module has been loaded in your X
[     2.822] (EE) NVIDIA(0):     server, and that the module is the NVIDIA GLX module.  If
[     2.822] (EE) NVIDIA(0):     you continue to encounter problems, Please try
[     2.822] (EE) NVIDIA(0):     reinstalling the NVIDIA driver.
```

I do not have disk space nor time to rebuild master (this missingglx branch) so I am asking politely that someone with nvidia device with this error tests it... to reproduce the error, set `services.xserver.videoDrivers = [ "nvidia" ];`, rebuild, reboot and just run the glxgears and if you have the this problem then it will complain about the missing GLX, also compositing will not work (I could not even successfully log into kde5) and E19 was complaining about this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6920
base-commit: 341705a868875f18495fe0df29f50f56ff807629
