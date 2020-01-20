From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Mon, 20 Jan 2020 08:07:28 +0000
Message-ID: <78056.c576154900@nixpkgs.nixlore.dev>
In-Reply-To: <78056@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#issuecomment-576154900
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Out of interest, is local ota-upload working for you?
```
$ avahi-resolve -n frosch.local
frosch.local	192.168.0.119

$ esphome frosch.yaml upload
INFO Reading configuration frosch.yaml...
Found multiple options, please choose one:
  [1] /dev/ttyUSB0 (USB2.0-Serial)
  [2] Over The Air (frosch.local)
(number): 2
INFO Resolving IP address of frosch.local
WARNING Exception occurred:
Traceback (most recent call last):
  File "/nix/store/lv8x1rbfk72686y7701pq8iwvflvp8bb-esphome-1.14.3/lib/python3.7/site-packages/esphome/zeroconf.py", line 757, in send
    bytes_sent = s.sendto(packet, 0, (_MDNS_ADDR, _MDNS_PORT))
OSError: [Errno 126] Required key not available
```

cheers
