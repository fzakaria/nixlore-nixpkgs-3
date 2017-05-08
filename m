From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS Event Daemon Service Not Working - error (Reason: Invalid argument)
Date: Mon, 08 May 2017 00:36:36 +0000
Message-ID: <25566.c299747396@nixpkgs.nixlore.dev>
In-Reply-To: <25566@nixpkgs.nixlore.dev>
References: <25566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25566#issuecomment-299747396
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing something incorrectly but it's not working properly for me. On other systems I have always simply set: 

```
ZED_EMAIL_ADDR="root"
ZED_EMAIL_PROG="mail"
ZED_NOTIFY_VERBOSE=1 
```

And it is sent me messages upon starting scrubs and other events. 

On Nix I set: 

```
ZED_EMAIL_ADDR="root"
ZED_EMAIL_PROG="sendmail"
ZED_NOTIFY_VERBOSE=1 
```

But it doesn't send me messages upon events such as a scrub. 

```
zpool events
May  7 2017 16:48:02.706130440 ereport.fs.zfs.scrub.start
May  7 2017 17:00:08.159127822 ereport.fs.zfs.scrub.finish
```

I tried enabling it to start on boot 

```
systemd.services.zfs-zed.enable = true;
```

But it didn't seem to start. 

```
systemctl status zfs-zed
● zfs-zed.service - ZFS Event Daemon (zed)
   Loaded: loaded (/nix/store/dc1vn4p548bzxvvj9i6vsrir7bzlyjl7-zfs-user-0.6.5.9/etc/systemd/system/zfs-zed.
  Drop-In: /nix/store/09sfinlavxvrgky7dr6gjj3c4vvp3cki-system-units/zfs-zed.service.d
           └─overrides.conf
   Active: inactive (dead)
     Docs: man:zed(8) 
```

I had to explicitly start the service. 

```
systemctl start zfs-zed
systemctl status zfs-zed
● zfs-zed.service - ZFS Event Daemon (zed)
   Loaded: loaded (/nix/store/dc1vn4p548bzxvvj9i6vsrir7bzlyjl7-zfs-user-0.6.5.9/etc/systemd/system/zfs-zed.
  Drop-In: /nix/store/09sfinlavxvrgky7dr6gjj3c4vvp3cki-system-units/zfs-zed.service.d
           └─overrides.conf
   Active: active (running) since Sun 2017-05-07 16:45:00 PDT; 3min 11s ago
     Docs: man:zed(8)
 Main PID: 5852 (zed)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/zfs-zed.service
           └─5852 /nix/store/dc1vn4p548bzxvvj9i6vsrir7bzlyjl7-zfs-user-0.6.5.9/sbin/zed -F 
```

Then after starting a scrub I don't get any messages. 

I have a MTA set up and can send email.
