From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Wed, 09 Dec 2015 22:31:24 +0000
Message-ID: <11491.c163421386@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-163421386
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary from upstream bug:

It seems the default behaviour for the vp8enc element is to produce "best quality". This hogs the CPU and starves the audio element until it drops samples. It's trivial to fix on the command line by specifying "vp8enc deadline=1" (which tells the encoder that the frame has a 1 us deadline, a.k.a. real-time mode).

I'm not sure where the differing behaviour comes from (gst 1.4 -> 1.6), but I really think Cheese should specify "deadline=1" in its gstreamer pipeline. That is at least one way to fix the issue.
