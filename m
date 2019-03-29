From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Fri, 29 Mar 2019 16:28:35 +0000
Message-ID: <57837.c478062957@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-478062957
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan Thanks for the video, that was interesting to see. I'm sorry to hear that it is broken, maybe we should flip `useVaapi` to false asap to minimize the amount of disruption to users? @bendlas ?

@hyperfekt This is an interesting idea. I wonder if we should try to get in touch or start a "common thread" for distro Chromium-package maintainers to discuss best approaches. The patch currently excludes Nvidia, maybe it should exclude all non-Intel -- https://github.com/NixOS/nixpkgs/pull/57837/files#diff-58a5fed9a4a5453d7f82957c8a706606R111 ?

Alternatively, we leave `useVaapi` on, and we edit the patch to make the flag opt-in, rather than opt-out. This leaves the functionality in the build, but disabled, and we can expect this to work since @ivan is saying that the build is usable with the current flag flipped.

I think I prefer the last option, personally, but would need some time to try to make the necessary changes and it would mean we're diverging from the patch that other distros are carrying.
