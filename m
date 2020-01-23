From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Thu, 23 Jan 2020 14:13:31 +0000
Message-ID: <78286.c577698576@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-577698576
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma, here:
```console
$ systemctl suspend
$ journalctl | grep -C 10 systemd-sleep | tail -n 20
janv. 23 15:08:31 Alexey-BU403UA-NixOS kernel: wlp1s0: authenticated
janv. 23 15:08:31 Alexey-BU403UA-NixOS kernel: wlp1s0: associate with 18:64:72:d2:ca:81 (try 1/3)
janv. 23 15:08:31 Alexey-BU403UA-NixOS kernel: wlp1s0: RX AssocResp from 18:64:72:d2:ca:81 (capab=0x431 status=0 aid=1)
janv. 23 15:08:31 Alexey-BU403UA-NixOS wpa_supplicant[907]: wlp1s0: Associated with 18:64:72:d2:ca:81
janv. 23 15:08:31 Alexey-BU403UA-NixOS wpa_supplicant[907]: wlp1s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
janv. 23 15:08:31 Alexey-BU403UA-NixOS kernel: wlp1s0: associated
janv. 23 15:08:31 Alexey-BU403UA-NixOS wpa_supplicant[907]: wlp1s0: WPA: Key negotiation completed with 18:64:72:d2:ca:81 [PTK=CCMP GTK=CCMP]
janv. 23 15:08:31 Alexey-BU403UA-NixOS wpa_supplicant[907]: wlp1s0: CTRL-EVENT-CONNECTED - Connection to 18:64:72:d2:ca:81 completed [id=0 id_str=]
janv. 23 15:08:31 Alexey-BU403UA-NixOS kernel: PM: suspend exit
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd-sleep[6374]: System resumed.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: systemd-suspend.service: Succeeded.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: Started Suspend.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: Stopped target Sleep.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: Reached target Suspend.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: Starting Post-Resume Actions...
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: Stopped target Suspend.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd-logind[880]: Operation 'sleep' finished.
janv. 23 15:08:31 Alexey-BU403UA-NixOS avahi-daemon[715]: Leaving mDNS multicast group on interface enp0s31f6.IPv4 with address 139.124.6.173.
janv. 23 15:08:31 Alexey-BU403UA-NixOS avahi-daemon[715]: Interface enp0s31f6.IPv4 no longer relevant for mDNS.
janv. 23 15:08:31 Alexey-BU403UA-NixOS systemd[1]: post-resume.service: Succeeded.
```

@eadwu, i do not have persistent systemd journal, but i can enable it if you tell me what exactly to look for in it.
