From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Fri, 12 Sep 2014 07:49:21 +0000
Message-ID: <3833.c55371708@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-55371708
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick status report: I'm still working on this.

The hold up is that after 82797f98f2917e164db8691b516ed7f354b40ff4 (staging -> modular-stdenv merge by @vcunat) a lot of previously fixed things are broken:
- there are three zlibs again in stdenv + nixpkgs (was fixed before),
- xz depends on bootstrap-tools (because of xzdiff et al shebang stuff, was fixed before),
- gcc and zlib depends on bootstrap tools (new regression, didn't see it before).

I was debugging this issues yesterday, the first on is easy, the second one I didn't have time for yet.  But the third one was very tricky: both parents of the merge were correct, but the merge commit was bad.  Now I have the fix for it (it was an issue with patchelf's new setup-hook), but it took me long to figure this one out.

@vcunat: this is of course not to blame anyone, I totally understand the trickiness of the merge and I think this issue was inevitable.

My plan is to push the commits for the above mentioned fixes and for this PR to staging this weekend together (so I don't put unnecessary load on hydra multiple times).  I'll also go ahead with #3783 (if I don't receive objections), since the reappearance of the zlib issue shows that it's meaningful to have that.

Sorry for the delays.
