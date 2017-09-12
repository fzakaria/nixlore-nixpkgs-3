From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Tue, 12 Sep 2017 09:05:47 +0000
Message-ID: <29250.c328791012@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-328791012
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jörg Thalheim <notifications@github.com> writes:

> Strange I cannot remember having configured something with pulseaudio except enabling it - Am I just lucky for the last 5 years?

Which means your ALSA is working perfectly without any config.
Congratulations.

> Some ignorant question of mine since I did not use ALSA for a while:
>
> - Most laptops have at least 2 "soundcards" these days for HDMI and analog is switching between both easily possible?

Yes. ALSA will expose both to all applications. If you want to switch
between them without using application options ("ALSA output option
somewhere") you can do that with ALSA_PCM_CARD environment variable,
e.g.:

$ ALSA_PCM_CARD=PCH /bin/my-program

See
$ cat /nix/store/*-alsa-lib-1.1.4.1/share/alsa/pcm/default.conf
for how this implemented:

~~~~
#
# Default output
#

pcm.!default {
	@args [ CARD ]
	@args.CARD {
		type string
		default {
			@func getenv
			vars [
				ALSA_PCM_CARD
				ALSA_CARD
			]
			default {
				@func refer
				name defaults.pcm.card
			}
		}
	}
	type empty
	slave.pcm {
		# use card-specific definition if exists
		@func refer
		name {
			@func concat
			strings [
				"cards."
				{
					@func card_driver
					card $CARD
				}
				".pcm.default:CARD=" $CARD
			]
		}
		default {
			# use plughw as default
			type plug
			slave.pcm {
				type hw
				card $CARD
			}
			hint.device 0
		}
	}
	hint {
		description "Default Audio Device"
		device_output {
			@func refer
			name defaults.pcm.dmix.device
		}
		device_input {
			@func refer
			name defaults.pcm.dsnoop.device
		}
	}
}
~~~~

As I said, the only thing it can not do is switch on the fly. You have
to restart the application with another env (or use in-application
switcher, if it has one).

Once upon a time I looked at that code and decided I want to make
another bit of asound.conf hackery to do the same for pcms, not cards (I
have 3 sound cards and some very specific pcm setup). My asound.conf:

~~~~
# Internal Intel PCH, headphones
pcm.internal "cards.pcm.default:CARD=PCH"
ctl.internal ctl.sysdefault

# External recorder
pcm.external {
  type asym
  playback.pcm {
    type plug
    slave.pcm "dmix:CARD=name"
  }
  # no dsnoop for security reasons
  capture.pcm {
    type plug
    slave.pcm {
      type hw
      card "name"
    }
  }
}
ctl.external {
  type hw
  card "name"
}

# External USB audio card, speakers
# "notify" because I mostly play notification sounds using it
pcm.notify "cards.pcm.default:CARD=USB"
ctl.notify ctl.sysdefault

# Normal operation: play with internal, capture with external card
pcm.normal {
  type asym
  playback.pcm "internal"
  capture.pcm "external"
}
ctl.normal ctl.internal

# ENV hackery so that one could do
#   ALSA_DEFAULT_PCM=notify /bin/some-program
# and have everything in that process subtree to play though notify pcm
pcm.!default {
    @func refer
    name { @func concat
           strings [ "pcm."
                     { @func getenv
                       vars [ ALSA_DEFAULT_PCM ]
                       default "normal"
                     }
           ]
    }
}

ctl.!default {
    @func refer
    name { @func concat
           strings [ "ctl."
                     { @func getenv
                       vars [ ALSA_DEFAULT_CTL
                              ALSA_DEFAULT_PCM
                       ]
                       default "normal"
                     }
           ]
    }
}
~~~~

> - Can ALSA in the configuration we have on NixOS set the volume level per application?

Yes, you can create different pcms/plugs of "softvol" type. I don't use
it, though, I just configured volume using in-application softvol (mpv,
mplayer, cmus, almost anything has it already anyway) once and forgot.

> - What about Bluetooth headset support for ALSA these days?

No idea. Last time I tried it 10 years ago it worked fine.

Michael Raskin <notifications@github.com> writes:

> Unfortunately, whatever we do with Firefox build configuration, Pulseaudio is closer and closer to being required for sound support there. As I am running Firefox inside a separate UID, I run user-level Pulseaudio just for that user. (No opinion on NixOS setting beyond options being available, as I am not using that part of NixOS services in any case).

I hoped tor-browser people would fork that part too (because PulseAudio
is a security risk), but they seem to be very passive about it :(

My only hope now is `apulse`. I will run firefox using `apulse` for the
rest of history (or just switch to Pale Moon or something) if they
remove ALSA.
