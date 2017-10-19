From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Thu, 19 Oct 2017 08:21:34 +0000
Message-ID: <29392.c337835114@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-337835114
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screenrecording, `ctrl-shft-alt-R`, doesn't work as gnome-shell can't find `vp9enc`. Adding `gst_all_1.gst-plugins-good` to `buildInputs` fixes this, adding it to rpath isn't sufficient (nor necessary it seems), but can't hurt I guess.

I'm guessing `gst_all_1.gst-plugins-base` should be in `buildInputs` too, but not sure if the base plugin is used.
