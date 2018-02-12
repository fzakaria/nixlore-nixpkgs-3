From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrong localtime and UTC times
Date: Mon, 12 Feb 2018 05:17:33 +0000
Message-ID: <34874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34874
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have my system configured to
```
  time.timeZone = "Asia/Tokyo";
  time.hardwareClockInLocalTime = false; # by default false
```
but when I ask for the day, there seems to be something wrong, my local time should be 14:04 and UTC 5am (14h -9h)  yet it displays:
```
$ timedatectl                                                                                                                                              
      Local time: lun. 2018-02-12 23:04:03 JST
  Universal time: lun. 2018-02-12 14:04:03 UTC
        RTC time: lun. 2018-02-12 14:04:03
       Time zone: Asia/Tokyo (JST, +0900)
 Network time on: n/a
NTP synchronized: no
 RTC in local TZ: no
```
my locale shows but I don't think it interferes as LC_TIME should just change  the way time is formatted rather than  its value.                                                                                                                                       
```
LANG=fr_FR.UTF-8
LC_NUMERIC="fr_FR.UTF-8"
LC_TIME="fr_FR.UTF-8"
LC_ALL=
...
```
It seems like much software relies on /etc/timezone but this file doesn't exist for mee
I found the file /etc/zoneinfo/localtime, I am not sure how to interpret it but I am concerned by the GMT0 I see
```
cat /etc/zoneinfo/localtime                                                                                                                               
TZif2GMTTZif2�GMT
GMT0

```

## Technical details

I am basically on nixos-unstable with sandbox on
e860b651d6e297658e960c165fd231dbc0de1f9b
and I use home-manager (I haven't seen any setting thsat should interfere but you never know..)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34874
