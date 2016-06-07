From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improvements for FHS user chrootenv
Date: Tue, 07 Jun 2016 08:33:50 +0000
Message-ID: <16030.c224215035@nixpkgs.nixlore.dev>
In-Reply-To: <16030@nixpkgs.nixlore.dev>
References: <16030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16030#issuecomment-224215035
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abbradar.

Although I don't understand all the code, it looks like a nice cleanup (lots of removed code)! I tested it on NixOS and Ubuntu and it works fine.

I don't mind if you drop CHROOTENV_EXTRA_BINDS, because you've (bind)mounted everything already. At first I worried if more things would leak from host to env (like /usr/ or other places where binaries and libraries might be located), but it seems safe. The scary paths are handled by the env, the rest that is mapped from the host is just "convenient" (like I used CHROOTENV_EXTRA_BINDS to access extra disk before).

Observations:
- I had to add "gcc" in my expression (I build software in my FHS env). A comment in the commit message, why you remove gcc, would be appreciated. Is it just that it's not intended for building? I can add "gcc" to my expression now already (being explicit doesn't hurt), so I don't mind the change. Just curious.
- Due to multiple outputs change, I have to add "dev" to extraOutputsToInstall. I see you have a commit that adds "bin" to the default extraOutputsToInstall, but I guess "dev" is something users (me) should add themself, instead of having it on by default.
