From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble-1.2.4 and speech-dispatcher-0.7.1: speech-dispatcher can not find modules
Date: Sun, 26 Jan 2014 23:21:04 +0000
Message-ID: <1287.c33334191@nixpkgs.nixlore.dev>
In-Reply-To: <1287@nixpkgs.nixlore.dev>
References: <1287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1287#issuecomment-33334191
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

On Sun, Jan 26, 2014 at 10:03 PM, Andraz Brodnik
notifications@github.comwrote:

> Hmm seems that the espeak module is broken in speech-dispacher. Because
> the module config file points to the espeak executable as it would be in
> the env. Once I replace it to the full path the speech-dispatcher can
> connect to the espeak but returns an error.
> 
> [Sun Jan 26 21:43:21 2014 : 66051] speechd:  Initializing output module espeak with binary /nix/store/0p9mhd1phvdri8bz1xyds9xwhgx7r3sl-speech-dispatcher-0.7.1/lib/speech-dispatcher-modules/sd_espeak and configuration /nix/store/0p9mhd1phvdri8bz1xyds9xwhgx7r3sl-speech-dispatcher-0.7.1/etc/speech-dispatcher/modules//espeak.conf
> [Sun Jan 26 21:43:21 2014 : 66065] speechd:   Output module is logging to file /home/brodul/.speech-dispatcher/log//espeak.log
> [Sun Jan 26 21:43:21 2014 : 67622] speechd:  Module espeak loaded.
> [Sun Jan 26 21:43:21 2014 : 129784] speechd:  Error: Module reported error in request from speechd (code 3xx): 300-Opening sound device failed. Reason: The sound library wasn't compiled with PulseAudio support.. Can't open sound device.
> 300 UNKNOWN ERROR
> .
> [Sun Jan 26 21:43:21 2014 : 129826] speechd: ERROR: Can't initialize audio in output module, see reason above.
> [Sun Jan 26 21:43:21 2014 : 129862] speechd:   Couldn't load specified output module
> 
> I will make pull req that removes the text to speech support in mumble.
> Just to make it workable.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1287#issuecomment-33330317
> .
