From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Thu, 13 Feb 2020 17:31:17 +0000
Message-ID: <80005.c585876860@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-585876860
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to just remove the LD_PRELOAD line. This was needed to support some webcams which aren't the proper pixel format expected in libv4l1 apps. The one I hit this with was the logitech C310. Those might be fixed in zoom-us anyway.

See https://wiki.archlinux.org/index.php/Webcam_setup#V4L1_support
