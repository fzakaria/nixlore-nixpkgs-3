From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `sound.volumeStep` config option
Date: Mon, 31 Oct 2016 16:04:04 +0000
Message-ID: <20020.c257336236@nixpkgs.nixlore.dev>
In-Reply-To: <20020@nixpkgs.nixlore.dev>
References: <20020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20020#issuecomment-257336236
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Fair point. `sound.enableMediaKeys` does not work if PulseAudio is enabled, at least not without `hardware.pulseaudio.systemWide = true` or other extra work, because amixer is run as root and cannot connect to the user's PulseAudio daemon. That took me a while to figure out when I worked on this change, so even though it's disappointing, I understand your opinion.
