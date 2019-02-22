From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Fri, 22 Feb 2019 16:00:45 +0000
Message-ID: <56167.c466447552@nixpkgs.nixlore.dev>
In-Reply-To: <56167@nixpkgs.nixlore.dev>
References: <56167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167#issuecomment-466447552
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not the lack of PulseAudio daemon (it adds more problems IMO, see https://github.com/oxij/libcardiacarrest), but the fact that ALSA is broken on master since 18.03.

The simplest solution:

git revert e349ccc77febd45abbd14be14f7de123ec4a4da2 a43e33d0e48b2284ac3a2222d7f1965cef66f5e2

(Or at least #46490, so that you would notice the breakage).
