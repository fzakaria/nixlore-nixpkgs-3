From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Wed, 24 Apr 2024 19:46:52 +0000
Message-ID: <88299.c2075719167@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-2075719167
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I've now managed to update, but I still get this

```
[root@pi:~]# echo 'scan' | cec-client -s -d 1
opening a connection to the CEC adapter...
requesting CEC bus information ...
CEC bus information
===================
device #0: TV
address:       0.0.0.0
active source: no
vendor:        Unknown
osd string:    TV
CEC version:   unknown
power status:  unknown
language:      ???


device #1: Recorder 1
address:       1.0.0.0
active source: no
vendor:        Pulse Eight
osd string:    CECTester
CEC version:   1.4
power status:  on
language:      eng


currently active source: unknown (-1)
Segmentation fault (core dumped)

[
```

```
[root@pi:~]# uname -a
Linux pi 6.8.7 #1-NixOS SMP Wed Apr 17 09:23:43 UTC 2024 aarch64 GNU/Linux
```


```
[root@pi:~]# cec-client -i
libCEC version: 6.0.2,  compiled on 1980-01-01 00:00:00 by nixbld on Linux 6.8.6 (aarch64), features: P8_USB, DRM, P8_detect, RPi, Linux
```

Hmm, this command turned the TV on: 
```

[root@pi:~]# echo "on 0" | cec-client -s
```

..and this turned it off
```
echo "standby 0" | cec-client -s
```

, so I guess it works then, but 
1. The commands takes like 10 seconds to turn the TV on or off
2. The commands always ends with a segfault
