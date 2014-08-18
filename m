From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clementine bugfix and enhancements
Date: Mon, 18 Aug 2014 01:19:06 +0000
Message-ID: <3624.c52442445@nixpkgs.nixlore.dev>
In-Reply-To: <3624@nixpkgs.nixlore.dev>
References: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624#issuecomment-52442445
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought there was a license issue that prevented Hydra from building gst_plugins_ugly, but all the plugins are LGPL2. Since that dependency won't stop Hydra from building clementine, is there any reason we shouldn't just make clementine unconditionally depend on gst_plugins_bad and gst_plugins_ugly?

Also, are you sure that the direct pulseaudio dependency is needed? My understanding is that Pulseaudio playback is provided by gst_plugins_good.
