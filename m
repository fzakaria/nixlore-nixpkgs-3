From: "bcaccia" <bcaccia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Tue, 14 Jan 2020 17:08:06 +0000
Message-ID: <74742.c574276848@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-574276848
X-GitHub-Login: bcaccia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally been able to start Jack audio and get a program to see a valid jack output device by executing the following steps:

1. Upgraded my Nix install from 19.03 to 19.09 (may not be necessary, but it is an action that was taken)
2. In my nix config set `libjack2 jack2 qjackctl` to use the unstable versions:
```
unstable.libjack2 unstable.jack2 unstable.qjackctl
```
3. Rebuild my nix config and reboot

4. After rebooting, launched qjackctl and entered in the following Options:

**Setup -> Settings -> Options -> Execute script after Startup: check**

```
pactl load-module module-jack-sink channels=2; pactl load-module module-jack-source channels=2; pacmd set-default-sink jack_out
```
**Setup -> Settings -> Options -> Execute script on Shutdown: check**

```
pactl unload-module `pactl list|grep -A 3 jack-source|tail -1|awk '{ print $NF }'`;pactl unload-module `pactl list|grep -A 3 jack-sink|tail -1|awk '{ print $NF }'`
```

5. Start Jack server via qjackctl

At this point, VCV Rack works with Jack just fine. However Reaper and Helm do not show valid Jack output devices. I'm not sure if it has anything to do with the way those packages were built.
