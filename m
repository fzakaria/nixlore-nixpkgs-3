From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Tue, 04 Dec 2018 00:59:50 +0000
Message-ID: <47608.c443929385@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-443929385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to a gnome profile, first I still saw the screenshot from above.

I then started suspecting the video driver, played around with mesas env vars, used `LIBGL_ALWAYS_SOFTWARE=1` and suddenly it worked.

Annoyingly, I now can't get it back to not working, tried cleaning `.cache/zoom`, `.cache/qtshadercache` and `.zoom`, but there must be some other state file lying around somewhere, or broken state, that got fixed up while switching to the software renderer.

So it works now :man_shrugging:, @shosti can you try to reproduce, while keeping a close look at files updated while opening zoom then?
