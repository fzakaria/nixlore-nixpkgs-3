From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cheese can't find the vp8enc preset in gst-plugins-good
Date: Sat, 02 Dec 2017 03:56:21 +0000
Message-ID: <11634.c348665934@nixpkgs.nixlore.dev>
In-Reply-To: <11634@nixpkgs.nixlore.dev>
References: <11634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11634#issuecomment-348665934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that gstreamer only search system presets under: `$gstreamer/share/gstreamer-1.0/presets`

You are right, that is the problem.

Adding `${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets` to the `GST_PRESET_PATH` variable fixes this issue.
