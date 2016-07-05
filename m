From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Tue, 05 Jul 2016 18:28:46 +0000
Message-ID: <16713.c230562059@nixpkgs.nixlore.dev>
In-Reply-To: <16713@nixpkgs.nixlore.dev>
References: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713#issuecomment-230562059
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: Is it stable for you? At one point I saw pulseaudio network sources/sinks in pavucontrol, but now they don't appear anymore. "avahi-browse -at" shows the services all the time though (good). When the network sinks/sources were available in pavucontrol, I still couldn't use them (i.e. to output sound).

It seems you've followed https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Network/ by the book, so I don't understand what's wrong.

Disclaimer: I haven't used this feature before (in any distro).

I have two PCs on my network, rebuilt on this PR (on top of 0efd18746abd338d670ab82fa0d9e5411fd53329) with this config:

```
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;
    zeroconf.discovery.enable = true;
    zeroconf.publish.enable = true;
    tcp.enable = true;
    tcp.anonymousClients.allowAll = true;
  };
```
