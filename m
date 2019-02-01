From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Fri, 01 Feb 2019 15:08:19 +0000
Message-ID: <50254.c459753510@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-459753510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following configuration
```nix
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    gdb
  ];

  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    desktopManager.gnome3.enable = true;
  };

  systemd.coredump.enable = true;

  systemd.user.services.gvfs-daemon.serviceConfig.Environment = [
    "G_MESSAGES_DEBUG=all"
    "G_DEBUG=fatal_warnings"
  ];

  environment.enableDebugInfo = true;

  nixpkgs.overlays = [
    (self: super: {
      gnome3 = super.gnome3.overrideScope' (gself: gsuper: {
        gvfs = ((super.enableDebugging gsuper.gvfs).override {
          glib = (super.enableDebugging super.glib).overrideAttrs (attrs: {
            mesonBuildType = "debug";
          });
          fuse = super.enableDebugging super.fuse;
        }).overrideAttrs (attrs: {
          mesonBuildType = "debug";
        });
      });
    })
  ];
}
```
I get
```ShellSession
$ journalctl -u gvfs-daemon --user -b
-- Logs begin at Sat 2019-01-19 01:26:34 UTC, end at Fri 2019-02-01 14:46:04 UTC. --
Feb 01 14:40:32 nixos systemd[847]: Starting Virtual filesystem service...
Feb 01 14:40:32 nixos systemd[847]: Started Virtual filesystem service.
Feb 01 14:40:32 nixos .gvfsd-wrapped[1038]: posix_spawn avoided (automatic reaping requested) 
Feb 01 14:40:32 nixos .gvfsd-fuse-wra[1043]: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed
Feb 01 14:40:32 nixos systemd-coredump[1058]: Process 1043 (.gvfsd-fuse-wra) of user 1000 dumped core.

$ coredumpctl gdb
[…]
(gdb) bt
#0  _g_log_abort (breakpoint=breakpoint@entry=1) at ../glib/gmessages.c:557
#1  0x00007f77fbe2afef in g_logv (log_domain=0x7f77fc1372ef "GLib-GObject", log_level=G_LOG_LEVEL_CRITICAL, format=<optimized out>, args=args@entry=0x7f77fa05b8f0) at ../glib/gmessages.c:1371
#2  0x00007f77fbe2b1ed in g_log (log_domain=log_domain@entry=0x7f77fc1372ef "GLib-GObject", log_level=log_level@entry=G_LOG_LEVEL_CRITICAL, format=format@entry=0x7f77fbe7b9e4 "%s: assertion '%s' failed")
    at ../glib/gmessages.c:1413
#3  0x00007f77fbe2b831 in g_return_if_fail_warning (log_domain=log_domain@entry=0x7f77fc1372ef "GLib-GObject", 
    pretty_function=pretty_function@entry=0x7f77fc13aba0 <__FUNCTION__.14304> "g_object_new_with_properties", expression=expression@entry=0x7f77fc13a260 "G_TYPE_IS_OBJECT (object_type)")
    at ../glib/gmessages.c:2762
#4  0x00007f77fc10e152 in g_object_new_with_properties (object_type=0, n_properties=0, names=names@entry=0x0, values=values@entry=0x0) at ../gobject/gobject.c:1935
#5  0x00007f77fc10ef51 in g_object_new (object_type=<optimized out>, first_property_name=first_property_name@entry=0x0) at ../gobject/gobject.c:1645
#6  0x0000000000404ed3 in vfs_init (conn=0x2443584) at ../client/gvfsfusedaemon.c:2457
#7  0x00007f77fc72115b in fuse_fs_init (fs=0x2443230, conn=0x2443584) at fuse.c:2654
#8  0x00007f77fc7252ae in do_init (req=0x7f77f4000cc0, nodeid=<optimized out>, inarg=0x7f77fcd81038) at fuse_lowlevel.c:1836
#9  0x00007f77fc7261d1 in fuse_ll_process_buf (data=0x24433f0, buf=0x7f77fa05bd70, ch=<optimized out>) at fuse_lowlevel.c:2443
#10 0x00007f77fc722e73 in fuse_do_work (data=0x2463790) at fuse_loop_mt.c:117
#11 0x00007f77fbbb9567 in start_thread (arg=0x7f77fa05c700) at pthread_create.c:463
#12 0x00007f77fb8f01ff in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
```
