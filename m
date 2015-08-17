From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Mon, 17 Aug 2015 21:15:14 +0000
Message-ID: <9247.c131962846@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-131962846
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been digging around firefox / gstreamer / alsaLib to see where it pulls that file from. From what i can tell it should be reading ${alsaLib}/share/alsa/alsa.conf which instructs the library to load /etc/asound.conf. Obviously this isn't happening in gst1. I wonder if there is something different between gstreamer-ffmpeg and gst-libav which is causing this issue pnly for h.264 content.
