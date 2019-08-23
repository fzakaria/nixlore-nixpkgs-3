From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Fri, 23 Aug 2019 23:50:37 +0000
Message-ID: <67363.c524494853@nixpkgs.nixlore.dev>
In-Reply-To: <67363@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#issuecomment-524494853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Should not this be `/etc`.

    ```patch
    --- /nix/store/l4rvh7fp92ljip1924sb8ggyng13d55l-dbus-1.12.16/etc/dbus-1/session.conf
    +++ /nix/store/5aajva4nk6scppj33d8ksrm6azxpccxs-dbus-1.12.16/etc/dbus-1/session.conf
    @@ -3,7 +3,7 @@
     
     In older versions of dbus, this file defined the behaviour of the well-known
     session bus. That behaviour is now determined by
    -/etc/dbus-1/session.conf, which should not be edited.
    +/nix/store/5aajva4nk6scppj33d8ksrm6azxpccxs-dbus-1.12.16/share/dbus-1/session.conf, which should not be edited.
     
     For local configuration changes, create a file
     session-local.conf or files matching session.d/*.conf in the same directory
    @@ -12,7 +12,7 @@
     
     For upstream or distribution-wide defaults that can be overridden
     by a local sysadmin, create files matching
    -/etc/dbus-1/session.d/*.conf instead.
    +/nix/store/5aajva4nk6scppj33d8ksrm6azxpccxs-dbus-1.12.16/share/dbus-1/session.d/*.conf instead.
     -->
     <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN"
      "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
    ```
    ([source](https://gitlab.freedesktop.org/dbus/dbus/blob/dbus-1.12.16/bus/legacy-config/session.conf.in))

    **Edit:** We are dropping the [include](https://gitlab.freedesktop.org/dbus/dbus/blob/dbus-1.12.16/bus/system.conf.in#L103) in the stylesheet. Perhaps we should remove it in `postInstall`. :heavy_check_mark:

2. Hmm, I do not know how it could work before (perhaps it was replaced somewhere) but for setuid, the store path will not work:
    ```patch
    --- /nix/store/l4rvh7fp92ljip1924sb8ggyng13d55l-dbus-1.12.16/share/dbus-1/system.conf
    +++ /nix/store/5aajva4nk6scppj33d8ksrm6azxpccxs-dbus-1.12.16/share/dbus-1/system.conf
    @@ -24,7 +24,7 @@
       <standard_system_servicedirs/>
     
       <!-- This is a setuid helper that is used to launch system services -->
    +  <servicehelper>/libexec/dbus-daemon-launch-helper</servicehelper>
    *  <servicehelper>/nix/store/5aajva4nk6scppj33d8ksrm6azxpccxs-dbus-1.12.16/libexec/dbus-daemon-launch-helper</servicehelper>
     
       <!-- Write a pid file -->
       <pidfile>/run/dbus/pid</pidfile>

    ```
    ([source](https://gitlab.freedesktop.org/dbus/dbus/blob/dbus-1.12.16/bus/system.conf.in))

    **Edit:** we are replacing the value in the stylesheet. :heavy_check_mark:

3. This looks good

    ```patch
    --- /nix/store/95wb8nr32bhi2fnfpj3qpspv8j0y2l54-dbus-1.12.16-dev/lib/pkgconfig/dbus-1.pc
    +++ /nix/store/kvrkj9icq3pgj969lmw2dkd7kjyvvly5-dbus-1.12.16-dev/lib/pkgconfig/dbus-1.pc
    @@ -7,7 +7,7 @@
     system_bus_default_address=unix:path=/run/dbus/system_bus_socket
     datarootdir=${prefix}/share
    -datadir=/etc
    +datadir=${datarootdir}
     sysconfdir=/etc
     session_bus_services_dir=${datadir}/dbus-1/services
     system_bus_services_dir=${datadir}/dbus-1/system-services
    ```
    :heavy_check_mark:
