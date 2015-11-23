From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 22:06:39 +0000
Message-ID: <11224.c159081485@nixpkgs.nixlore.dev>
In-Reply-To: <11224@nixpkgs.nixlore.dev>
References: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224#issuecomment-159081485
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a left-over state problem anymore. I deleted `/tmp`, `/var/lib/sddm`, and `/run/sddm`, but it still won't start. It gives the same `xauth` error as above.

Here's one hint about what's going on: normally, `sddm` creates Xauthority files named `/tmp/sddm-$DISPLAY-xxxxxx`. However, when I get the `xauth` error, the files are named `/tmp/sddm--xxxxxx` as if `$DISPLAY` were empty. `sddm-helper` has to specify `$DISPLAY` for `xauth`, so its absence would certainly cause an error such as what I'm seeing. But, how could it be unset?!
