From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: confusion using JACK with PulseAudio
Date: Wed, 29 Jul 2015 05:23:18 +0000
Message-ID: <9036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9036
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the [Using JACK With PulseAudio](https://nixos.org/wiki/Audio_HOWTO#Using_JACK_with_PulseAudio) wiki instructions leads to this scenario:

![screenshot - 07282015 - 10 05 16 pm](https://cloud.githubusercontent.com/assets/106511/8950465/d315451c-3576-11e5-928a-6ef2059a85f5.png)

I believe by default the PulseAudio JACK Sink and PulseAudio JACK Source are switched around.

In PulseAudio lingo, "Sink" means an output device, and "Source" means an input device. Yet, the Sink is registered as a readable client and the Source is registered as a writable client, which is backwards.

I think this happened because when you register a port, JackPortIsOutput/JackPortIsInput is relative to the server, not the client. See: https://github.com/jackaudio/example-clients/blob/master/simple_client.c#L121

Indeed, applications are happily outputting to PulseAudio, but they go silent when I turn the JACK server on. This is explained by my hypothesis above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9036
