From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cheese will not close once a video is recorded, causes spiked CPU usage.
Date: Mon, 10 Jul 2017 20:22:54 +0000
Message-ID: <15790.c314224955@nixpkgs.nixlore.dev>
In-Reply-To: <15790@nixpkgs.nixlore.dev>
References: <15790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15790#issuecomment-314224955
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problems with thumbnails and webm-related issues on 17.03 and master.

It doesn't seem to crash on exit in my testing.

Playing with `propagatedUserEnvPkgs` gets problems with missing `gnome-video-effects` to disappear, adding gstreamer bits (like is done in totem or sushi) doesn't seem to be sufficient (I'm no expert here).

Related: #11634 (#247?).
