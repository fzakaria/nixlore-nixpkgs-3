From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SRT support for gstreamer
Date: Wed, 23 Jan 2019 00:22:57 +0000
Message-ID: <54380.c456617729@nixpkgs.nixlore.dev>
In-Reply-To: <54380@nixpkgs.nixlore.dev>
References: <54380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54380#issuecomment-456617729
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I cannot reproduce the pipeline crash on account of not having a webcam on this device:
>
> Reproducing the crash requires running the code from #54398

@jtojnar I realise I didn't actually address the key thing you mentioned: That you can't test it because of lack of webcam.

Here is how you can test it with a fake video source, `videotestsrc`:

* In terminal 1:
  * `gst-launch-1.0 videotestsrc ! x264enc bitrate=8000 tune=zerolatency key-int-max=15 ! video/x-h264, profile=baseline ! mpegtsmux ! srtserversink uri=srt://0.0.0.0:5000/`
* In terminal 2:
  * `gst-launch-1.0 srtclientsrc uri=srt://127.0.0.1:5000 ! decodebin ! autovideosink`

Note that this is for the version of gstreamer 1.14 on which this PR is based. These commands will [change slightly for 1.16, says upstream](https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/issues/874#note_106395).

> I too haven't figured out how to actually run this thing yet; I'll post here once I have.

I have now successfully tested this stuff and the basic functionality works.

---

Ready to merge from my side.
