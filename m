From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pulseaudio support for 32bit alsa app playback on 64bit linux.
Date: Mon, 22 Sep 2014 23:49:02 +0000
Message-ID: <4057.c56460527@nixpkgs.nixlore.dev>
In-Reply-To: <4057@nixpkgs.nixlore.dev>
References: <4057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4057#issuecomment-56460527
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run 32bit+64bit alsamixer and aplay from alsaUtils. The first requires the control plugin, the later requires the pcm plugin. Can also testing with any 32bit/64bit apps that are not built with pulseaudio support (or give a choice of playback option - like vlc). Make sure that alsa isn't grabbing the sound card over the top of pulseaudio - you should see the alsa playback if you run pavucontrol.
