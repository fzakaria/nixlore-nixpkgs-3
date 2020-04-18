From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Sat, 18 Apr 2020 16:52:06 +0000
Message-ID: <6860.c615902599@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-615902599
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I opened this issue I'm not sure what to do with it, but since learning more about alsa config this is no longer an issue for me.  I'll post my config hoping it helps people:

I have `(alsaPlugins.override {inherit libjack2;})` in my `environment.systemPackages`

And my config looks like this:
```
  sound.extraConfig =
    ''
        pcm.!default {
            type plug
            slave.pcm {
              @func getenv
              vars [ ALSAPCM ]
              default "rawjack"
            }
        }

        ctl.!default {
            type hw
            card 1
        }

        pcm_type.jack {
          lib "${pkgs.alsaPlugins}/lib/alsa-lib/libasound_module_pcm_jack.so"
        }

        # Routing ALSA to jack:
        # <http://jackaudio.org/faq/routing_alsa.html>.
        pcm.rawjack {
          type jack
          playback_ports {
            0 system:playback_1
            1 system:playback_2
          }

          capture_ports {
            0 system:capture_1
            1 system:capture_2
          }
        }

        #asym fun start here. we define one pcm device called "dmixed"
        pcm.dmixed {
            ipc_key 1025
            type dmix
            slave {
              pcm "hw:1,0"
              period_time 0
              period_size 1024
              buffer_size 4096
              rate 44100
            }
        }

        #one called "dsnooped" for capturing
        pcm.dsnooped {
            ipc_key 1027
            type dsnoop
            slave.pcm "hw:1,0"
        }

        #and this is the real magic
        pcm.asymed {
            type asym
            playback.pcm "dmixed"
            capture.pcm "dsnooped"
        }

        #a ctl device to keep xmms happy
        ctl.pasymed {
            type hw
            card 1
        }

        #for aoss:
        pcm.dsp0 {
            type plug
            slave.pcm "asymed"
        }

        ctl.mixer0 {
            type hw
            card 1
        }
  '';
```
This finds the jack plugin just fine due to the
```
pcm_type.jack {
  lib "${pkgs.alsaPlugins}/lib/alsa-lib/libasound_module_pcm_jack.so"
}
```
If I want to run something (for example steam) that won't be able to run with jack then I just fallback to my mixing PCM with
- stopping jack
- exporting `ALSAPCM=asymed`
