From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa: allow 'sound.mediaKeys.enable' to work even when 'hardware.pulseaudio.enable' is used
Date: Tue, 24 Sep 2019 00:23:16 +0000
Message-ID: <67227.c534335578@nixpkgs.nixlore.dev>
In-Reply-To: <67227@nixpkgs.nixlore.dev>
References: <67227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67227#issuecomment-534335578
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a force push to use pactl instead of pamixer. I didn't realize that you could use @DEFAULT_SINK@ for pactl until today (its not in the manpage). 

This simplifies the PR a bit as I no longer needed to modify the volumeStep type so this should be much less intrusive. Should work with all existing configurations. I checked everything again just to be sure it still works and its good to go.

Any takers?
