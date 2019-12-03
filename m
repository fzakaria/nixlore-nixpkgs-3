From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Tue, 03 Dec 2019 15:58:59 +0000
Message-ID: <74904.c561233063@nixpkgs.nixlore.dev>
In-Reply-To: <74904@nixpkgs.nixlore.dev>
References: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-561233063
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `glibcLocales` and the `preCheck` might be a good idea anyway-- looks like they might not be needed on glibc, at least it seems fine when dropping them locally.

I don't have the deps for this handy (using musl), but the usual fix is to drop glibcLocales if possible (or conditionally include it if needed).  Right now I'm not remembering why pulling in glibcLocales breaks things (instead of simply being unnecessary), but it's easy enough to test regardless ;).

Can you try dropping glibcLocales and the preCheck, see if that helps or changes things?

---

FWIW now that we include `C.UTF-8` locale in glibc, that's almost always better for things like "generic UTF-8 locale for testing" and avoids hardcoding en_US... all without needing to pull in `glibcLocales` for sake of a reasonable locale.

Treewide cleanup of `en_US.UTF-8` (and `glibcLocales` when it is only pulled in to provide that locale) might be a good idea.
