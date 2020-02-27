From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] indicator-cpufreq: init at bzr 98
Date: Thu, 27 Feb 2020 13:34:15 +0000
Message-ID: <81174.c591973022@nixpkgs.nixlore.dev>
In-Reply-To: <81174@nixpkgs.nixlore.dev>
References: <81174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81174#issuecomment-591973022
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this dbus conf is a security vulnerability
```
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
"http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
 <!-- To the extent possible under law, David D. Lowe has waived all 
 copyright and related or neighboring rights to this file.
 License: http://creativecommons.org/publicdomain/zero/1.0/ -->
<busconfig>
  <type>system</type>
  <!-- Only root can own the service -->
  <policy user="root">
    <allow own="com.ubuntu.IndicatorCpufreqSelector"/>
    <allow send_interface="com.ubuntu.IndicatorCpufreqSelector"/>
  </policy>

  <!-- Allow anyone to invoke methods on the interfaces -->
  <policy context="default">
    <allow send_interface="com.ubuntu.IndicatorCpufreqSelector"/>
  </policy>
</busconfig>
```
The comment at the beginning is false. everybody is allowed to own the
service on the D-Bus system bus.
