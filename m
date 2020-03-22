From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libaom aomenc creates only noise
Date: Sun, 22 Mar 2020 15:38:06 +0000
Message-ID: <83133.c602227687@nixpkgs.nixlore.dev>
In-Reply-To: <83133@nixpkgs.nixlore.dev>
References: <83133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83133#issuecomment-602227687
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out aomenc needs raw video, NOT ffv1 even if it is technically -I420

`ffmpeg -i source -f yuv4mpegpipe - | aomenc -` is the solution here. Nothing to do with nix.
