From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Fri, 06 Dec 2019 21:53:18 +0000
Message-ID: <75120.c562750605@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-562750605
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus-monitor shows this when I start `tagainijisho`:

```
method call time=1575669030.923587 sender=:1.193 -> destination=org.freedesktop.DBus serial=1 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=Hello
method return time=1575669030.923602 sender=org.freedesktop.DBus -> destination=:1.193 serial=1 reply_serial=1
   string ":1.193"
signal time=1575669030.923622 sender=org.freedesktop.DBus -> destination=(null destination) serial=211 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.193"
   string ""
   string ":1.193"
signal time=1575669030.923633 sender=org.freedesktop.DBus -> destination=:1.193 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.193"
method call time=1575669030.923764 sender=:1.193 -> destination=org.freedesktop.DBus serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0='org.gtk.vfs.Daemon'"
method return time=1575669030.923772 sender=org.freedesktop.DBus -> destination=:1.193 serial=3 reply_serial=2
method call time=1575669030.923825 sender=:1.193 -> destination=org.freedesktop.DBus serial=3 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=StartServiceByName
   string "org.gtk.vfs.Daemon"
   uint32 0
method return time=1575669030.923836 sender=org.freedesktop.DBus -> destination=:1.193 serial=4 reply_serial=3
   uint32 2
method call time=1575669030.923946 sender=:1.193 -> destination=org.freedesktop.DBus serial=4 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=GetNameOwner
   string "org.gtk.vfs.Daemon"
method return time=1575669030.923952 sender=org.freedesktop.DBus -> destination=:1.193 serial=5 reply_serial=4
   string ":1.4"
method call time=1575669030.924066 sender=:1.193 -> destination=:1.4 serial=5 path=/org/gtk/vfs/Daemon; interface=org.gtk.vfs.Daemon; member=ListMonitorImplementations
method return time=1575669030.924310 sender=:1.4 -> destination=:1.193 serial=90 reply_serial=5
   array [
      struct {
         string "GProxyVolumeMonitorUDisks2"
         string "org.gtk.vfs.UDisks2VolumeMonitor"
         boolean true
         int32 4
         array [
         ]
      }
      struct {
         string "GProxyVolumeMonitorMTP"
         string "org.gtk.vfs.MTPVolumeMonitor"
         boolean false
         int32 0
         array [
         ]
      }
      struct {
         string "GProxyVolumeMonitorGPhoto2"
         string "org.gtk.vfs.GPhoto2VolumeMonitor"
         boolean false
         int32 0
         array [
         ]
      }
      struct {
         string "GProxyVolumeMonitorAfc"
         string "org.gtk.vfs.AfcVolumeMonitor"
         boolean false
         int32 0
         array [
         ]
      }
   ]
signal time=1575669030.924534 sender=org.freedesktop.DBus -> destination=:1.193 serial=5 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.193"
signal time=1575669030.924548 sender=org.freedesktop.DBus -> destination=(null destination) serial=212 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.193"
   string ":1.193"
   string ""

[25 second delay here]

method call time=1575669093.197724 sender=:1.201 -> destination=org.freedesktop.DBus serial=1 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=Hello
method return time=1575669093.197739 sender=org.freedesktop.DBus -> destination=:1.201 serial=1 reply_serial=1
   string ":1.201"
signal time=1575669093.197751 sender=org.freedesktop.DBus -> destination=(null destination) serial=227 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.201"
   string ""
   string ":1.201"
signal time=1575669093.197763 sender=org.freedesktop.DBus -> destination=:1.201 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.201"
signal time=1575669093.209086 sender=:1.0 -> destination=(null destination) serial=143 path=/org/xfce/SessionManager; interface=org.xfce.Session.Manager; member=ClientRegistered
   object path "/org/xfce/SessionClients/2b519d269_dc82_4508_ae99_944d4ba03adc"
signal time=1575669093.209099 sender=:1.0 -> destination=(null destination) serial=144 path=/org/xfce/SessionClients/2b519d269_dc82_4508_ae99_944d4ba03adc; interface=org.xfce.Session.Client; member=StateChanged
   uint32 0
   uint32 4
signal time=1575669093.364456 sender=:1.0 -> destination=(null destination) serial=145 path=/org/xfce/SessionClients/2b519d269_dc82_4508_ae99_944d4ba03adc; interface=org.xfce.Session.Client; member=StateChanged
   uint32 4
   uint32 0
method call time=1575669093.476143 sender=:1.201 -> destination=org.freedesktop.DBus serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0='org.freedesktop.IBus'"
method return time=1575669093.476166 sender=org.freedesktop.DBus -> destination=:1.201 serial=3 reply_serial=2
method call time=1575669093.476191 sender=:1.201 -> destination=org.freedesktop.DBus serial=3 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=GetNameOwner
   string "org.freedesktop.IBus"
method return time=1575669093.476201 sender=org.freedesktop.DBus -> destination=:1.201 serial=4 reply_serial=3
   string ":1.19"
```
