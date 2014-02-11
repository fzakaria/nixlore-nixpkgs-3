From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 27 and nss 3.15.4
Date: Tue, 11 Feb 2014 09:17:45 +0000
Message-ID: <1699.c34737437@nixpkgs.nixlore.dev>
In-Reply-To: <1699@nixpkgs.nixlore.dev>
References: <1699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1699#issuecomment-34737437
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you see the same error (no rule to make target /.../header.py)?

I unpacked, and there is indeed a rule that DictionaryHelpers.cpp depends on $(LIBXUL_DIST)/sdk/bin/header.py.  I couldn't find any rule for generating headers.py.  In fact, there is no .../objdir/sdk directory at all after running configurePhase.

Should we report it to Mozilla, or is there some way it could still be our fault?  (I'm always a bit fuzzy about the ins and outs of autoconf etc, but a rule depending on header.py, with no rule to generate header.py, sounds like a bug to me.)

For the time being, does it make sense to disable parallel builds for xulrunner?
