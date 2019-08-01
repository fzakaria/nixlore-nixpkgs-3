From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for Pluto, soundcards, and optionally USRP
Date: Thu, 01 Aug 2019 17:01:32 +0000
Message-ID: <65671.c517373738@nixpkgs.nixlore.dev>
In-Reply-To: <65671@nixpkgs.nixlore.dev>
References: <65671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65671#issuecomment-517373738
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally:
- libusb1 is needed in libiio for Pluto
- libiio enables Pluto SDR support
- pyaudio enables soundcard support
- uhd enables USRP support
USPR support is disabled by default because uhd comes with it is >400 MB of unused bitstreams. It may be possible to split uhd into multiple outputs to only depend on the library.

I successfully tested Pluto SDR support under NixOS with libiio's udev rule installed, but did not try others.

UHR should work under darwin, but I'm unable to test it.

Relevent UHR's documentation:
- https://github.com/jopohl/urh/wiki/Supported-devices
- https://github.com/jopohl/urh/wiki/Dependencies
