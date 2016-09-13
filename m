From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Tue, 13 Sep 2016 21:31:57 +0000
Message-ID: <18390.c246831596@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-246831596
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output of `dbus-monitor`:

```
method call time=1473801704.705923 sender=:1.24 -> destination=org.freedesktop.DBus serial=1 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=Hello
method return time=1473801704.705937 sender=org.freedesktop.DBus -> destination=:1.24 serial=1 reply_serial=1
   string ":1.24"
signal time=1473801704.705944 sender=org.freedesktop.DBus -> destination=(null destination) serial=53 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.24"
   string ""
   string ":1.24"
signal time=1473801704.705951 sender=org.freedesktop.DBus -> destination=:1.24 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.24"
method call time=1473801704.706152 sender=:1.24 -> destination=org.freedesktop.DBus serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.Notifications',interface='org.freedesktop.Notifications',path='/org/freedesktop/Notifications'"
method return time=1473801704.706161 sender=org.freedesktop.DBus -> destination=:1.24 serial=3 reply_serial=2
method call time=1473801704.706197 sender=:1.24 -> destination=org.freedesktop.DBus serial=3 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0='org.freedesktop.Notifications'"
method return time=1473801704.706205 sender=org.freedesktop.DBus -> destination=:1.24 serial=4 reply_serial=3
method call time=1473801704.706532 sender=:1.24 -> destination=org.freedesktop.DBus serial=4 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=StartServiceByName
   string "org.freedesktop.Notifications"
   uint32 0
error time=1473801704.706549 sender=org.freedesktop.DBus -> destination=:1.24 error_name=org.freedesktop.DBus.Error.ServiceUnknown reply_serial=4
   string "The name org.freedesktop.Notifications was not provided by any .service files"
method call time=1473801704.706679 sender=:1.24 -> destination=org.freedesktop.DBus serial=5 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=GetNameOwner
   string "org.freedesktop.Notifications"
method return time=1473801704.706690 sender=org.freedesktop.DBus -> destination=:1.24 serial=6 reply_serial=5
   string ":1.0"
method call time=1473801704.706826 sender=:1.24 -> destination=:1.0 serial=6 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=GetServerInformation
method return time=1473801704.706960 sender=:1.0 -> destination=:1.24 serial=4 reply_serial=6
   string "naughty"
   string "awesome"
   string "3.5"
   string "1.0"
method call time=1473801704.707160 sender=:1.24 -> destination=:1.0 serial=7 path=/org/freedesktop/Notifications; interface=org.freedesktop.Notifications; member=Notify
   string "alarm-clock"
   uint32 0
   string "alarm-clock"
   string "Alarm!"
   string "You can snooze or stop alarms from the Alarm Clock menu."
   array [
   ]
   array [
   ]
   int32 -1
signal time=1473801704.709461 sender=org.freedesktop.DBus -> destination=:1.0 serial=6 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string "org.freedesktop.Notifications"
signal time=1473801704.709482 sender=org.freedesktop.DBus -> destination=(null destination) serial=7 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string "org.freedesktop.Notifications"
   string ":1.0"
   string ""
signal time=1473801704.709656 sender=org.freedesktop.DBus -> destination=:1.0 serial=7 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string "org.naquadah.awesome.awful"
signal time=1473801704.709664 sender=org.freedesktop.DBus -> destination=(null destination) serial=54 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string "org.naquadah.awesome.awful"
   string ":1.0"
   string ""
signal time=1473801704.709669 sender=org.freedesktop.DBus -> destination=:1.0 serial=8 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.0"
signal time=1473801704.709672 sender=org.freedesktop.DBus -> destination=(null destination) serial=55 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.0"
   string ":1.0"
   string ""
error time=1473801704.709676 sender=org.freedesktop.DBus -> destination=:1.24 error_name=org.freedesktop.DBus.Error.NoReply reply_serial=7
   string "Message recipient disconnected from message bus without replying"
signal time=1473801704.714984 sender=org.freedesktop.DBus -> destination=:1.24 serial=9 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.24"
signal time=1473801704.715005 sender=org.freedesktop.DBus -> destination=(null destination) serial=56 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.24"
   string ":1.24"
   string ""
signal time=1473801704.715081 sender=org.freedesktop.DBus -> destination=:1.21 serial=10 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string "com.pseudoberries.AlarmClock"
signal time=1473801704.715087 sender=org.freedesktop.DBus -> destination=(null destination) serial=57 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string "com.pseudoberries.AlarmClock"
   string ":1.21"
   string ""
signal time=1473801704.715148 sender=org.freedesktop.DBus -> destination=:1.21 serial=11 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.21"
signal time=1473801704.715156 sender=org.freedesktop.DBus -> destination=(null destination) serial=58 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.21"
   string ":1.21"
   string ""
signal time=1473801704.715419 sender=(null sender) -> destination=(null destination) serial=0 path=/org/freedesktop/DBus/Local; interface=org.freedesktop.DBus.Local; member=Disconnected
```
