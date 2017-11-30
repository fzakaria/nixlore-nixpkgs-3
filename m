From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system wide pulseaudio: allow non-root access
Date: Thu, 30 Nov 2017 23:07:22 +0000
Message-ID: <32044.c348350330@nixpkgs.nixlore.dev>
In-Reply-To: <32044@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044#issuecomment-348350330
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked that the regular user in the `audio` group can access PulseAudio. They do not need to read `/run/pulse/.config/pulse/cookie`. They just need to open `/run/pulse/native` and PulseAudio will accept any `audio` user using its `module-native-protocol-unix`. Do you have experience to the contrary?

Have you checked ESD? If so, how?
