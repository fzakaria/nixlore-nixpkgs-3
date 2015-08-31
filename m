From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: add missing mesa dependency
Date: Mon, 31 Aug 2015 17:30:16 +0000
Message-ID: <9560.c136436599@nixpkgs.nixlore.dev>
In-Reply-To: <9560@nixpkgs.nixlore.dev>
References: <9560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9560#issuecomment-136436599
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **ttuegel:** The latter was just qt53 + documentation + an IDE; I don't know why it was in the buildInputs to begin with.

Because when I pull in a ridiculously over-broad dependency, I go all the way and include a full IDE.

> **ttuegel:** non-modular Qt is going away.

:heart:

---

That FIXME wasn't meant to last this long; real life punched me in the face. Now, `fmit` uses the sane modular `qt5`, and ALSA support has been enabled to fix the breakage until I have free time again. This should solve the `-lGL` failure.

Is this an acceptable fix for the 15.09 branch?

@ttuegel: AFAICT, `pkgs/development/libraries/qt-5/5.4/` doesn't explicitly reference anything gstreamer-related anymore. Is there an announcement/RTFM(ail) on the new layout you could point me to?
