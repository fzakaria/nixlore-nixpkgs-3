From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 04:15:43 +0000
Message-ID: <49685.c437642505@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437642505
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the browser no longer executes:
```
[emmanuel@~/]$ brave-browser -v
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Trace/breakpoint trap
[emmanuel@~/]$ [12596:12596:1111/110757.228434:ERROR:sandbox_linux.cc(379)] InitializeSandbox() called with multiple threads in process gpu-process.
[12596:12596:1111/110757.228829:ERROR:broker_posix.cc(43)] Invalid node channel message

```
At that point it exits. An older version of the package works:
```
[emmanuel@~/]$ brave-browser -v
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
[13117:13117:1111/111010.229082:ERROR:sandbox_linux.cc(379)] InitializeSandbox() called with multiple threads in process gpu-process.                                                            
[13080:13191:1111/111010.468441:ERROR:object_proxy.cc(615)] Failed to call method: org.freedesktop.Notifications.GetCapabilities: object_path= /org/freedesktop/Notifications: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files                                                                                            
[13080:13101:1111/111011.972065:ERROR:rewards_service_impl.cc(133)] Failed to read file: /home/emmanuel/.config/BraveSoftware/Brave-Browser/Default/ledger_state
```
Here's a diff from the package that works to the current one:
```
33c33,34
<   zlib
---
>   zlib,
>   xdg_utils
67a69
>     xdg_utils
80c82,83
<     phases = [ "unpackPhase" "installPhase" ];
---
>     dontConfigure = true;
>     dontBuild = true;
90c93
<         cp -R opt/ $out
---
>         cp -R opt/ $out/opt
92,93c95,98
<         # Fix path to bash in $out/opt/brave.com/brave/brave-browser
<         substituteInPlace $out/opt/brave.com/brave/brave-browser \
---
>         export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
> 
>         # Fix path to bash in $BINARYWRAPPER
>         substituteInPlace $BINARYWRAPPER \
96c101
<         ln -sf $out/opt/brave.com/brave/brave-browser $out/bin/brave-browser
---
>         ln -sf $BINARYWRAPPER $out/bin/brave-browser
101a107,119
>         # Fix paths
>         substituteInPlace $out/share/applications/brave-browser.desktop \
>             --replace /usr/bin/brave-browser $out/bin/brave-browser
>         substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
>             --replace /opt/brave.com $out/opt/brave.com
>         substituteInPlace $out/share/menu/brave-browser.menu \
>             --replace /opt/brave.com $out/opt/brave.com
>         substituteInPlace $out/opt/brave.com/brave/default-app-block \
>             --replace /opt/brave.com $out/opt/brave.com
> 
>         # Replace xdg-settings and xdg-mime
>         ln -sf ${xdg_utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
>         ln -sf ${xdg_utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
```
