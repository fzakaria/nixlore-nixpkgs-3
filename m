From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sat, 21 May 2016 13:14:35 +0000
Message-ID: <15005.c220777205@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-220777205
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the order with the following change but it doesn't fix the problem for me. It must be something else.

``` diff
diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 5fb472e..6c22558 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -50,7 +50,7 @@ in
   };

   config = mkIf cfg.enable (mkMerge [{
-    boot.kernelModules = [ "vboxdrv" "vboxnetadp" "vboxnetflt" ];
+    boot.kernelModules = mkAfter [ "vboxdrv" "vboxnetadp" "vboxnetflt" ];
     boot.extraModulePackages = [ virtualbox ];
     environment.systemPackages = [ virtualbox ];

```

```
$ cat /etc/modules-load.d/nixos.conf
kvm-intel
ipv6
cpufreq_ondemand
loop
atkbd
ppp_mppe
nf_conntrack_ftp
tun
snd_pcm_oss
vboxdrv
vboxnetadp
vboxnetflt
```
