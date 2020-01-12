From: "bcaccia" <bcaccia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Sun, 12 Jan 2020 20:16:40 +0000
Message-ID: <74742.c573452714@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-573452714
X-GitHub-Login: bcaccia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer the above questions:

1. **Is the jack server running?**
Yes. This is confirmed by both the messages output in the QJackctl Message window as well as by running `ps aux | grep jackd`. 
It is also worth noting that when I start jack via QJackctl, Pulse audio does in fact suspend. I can tell because if I open a video in my web browser there is no audio playback.

2. **Can the applications connect to the jack server?**
No. No applications are able to connect to the jack server. I've tried Reaper, VCV Rack, and the Helm synthesizer. No Jack audio devices appear present. 

3. **Are they compiled with jack support?**
I am installing the following packages directly in my Nix config, all are compiled with Jack support.
```
# Music
    unstable.reaper helm zynaddsubfx unstable.vcv-rack unstable.sunvox qjackctl libjack2 jack2
```

**Other troubleshooting steps**

* Ran `jack_metro -b 200`. There was no audio output.
* `jack_lsp -c` shows valid capture and playback ports


This doesn't appear to be an issue with my actual Nix config. Although I haven't seen yours, presumably we have the same packages being installed, users are part of the same audio groups as suggested in the wiki, etc. I've also disabled Musnix just to make sure that wasn't a factor. 

I think this strictly has to do with post installation procedures.

@deliciouslytyped Would you be able to provide screenshots of what your QJackctl configuration settings are? Maybe we have something setup different there?
