From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system wide pulseaudio: allow non-root access
Date: Thu, 30 Nov 2017 12:54:58 +0000
Message-ID: <32044.c348180175@nixpkgs.nixlore.dev>
In-Reply-To: <32044@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044#issuecomment-348180175
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The important files are _.esd_auth_ and _.config/pulse/cookie_. Both are created by pulseaudio during start in mode 600 as use pulse and group pulse. Only root and the user pulse can access pulseaudio.

Shall I change my patch to use group _audio_ instead of _pulse-access_ (which is the way Debian does, see [1])?

[1] https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/SystemWide/
