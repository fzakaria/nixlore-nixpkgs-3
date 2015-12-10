From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Thu, 10 Dec 2015 18:06:53 +0000
Message-ID: <11491.c163704959@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-163704959
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed that warning (didn't pay enough attention)! Thanks!

Right, copying `$gst-plugins-good/share/gstreamer-1.0/presets/GstVP8Enc.prs` to `~/.local/share/gstreamer-1.0/presets/GstVP8Enc.prs` fixes it (no audio drop-outs). It is also possible to just edit `~/.local/share/gstreamer-1.0/presets/GstVP8Enc.prs` in-place (after Cheese has made the "Cheese Realtime" preset there): deadline=0 -> deadline=1.
- Why doesn't cheese find the "Profile Realtime" preset in gst-plugins-good?
- Why does it create a "Cheese Realtime" preset with deadline=0? It knows very well that "realtime" means "deadline=1" :-)

EDIT: fix typos, s/default/deadline/
