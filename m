From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Wed, 30 Oct 2019 09:27:03 +0000
Message-ID: <72126.c547811465@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-547811465
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't having, say, `sqlite-firefox` package specifically for Firefox an option?

We could probably just override the dependencies and fix them up to the right versions before passing them to Firefox. My fear here is that somebody touching the "real" expression might not be aware of the override practice we have for firefox and unintentionally breaks the build there.

That might not be as much of an issue for `sqlite` or even `nss` but it will likely be an issue with our rust infrastructure that we are consuming in the Firefox build. Just overriding things there will end up with very brittle expressions that might break on whenever `rustc` is updated. Also Firefox is usually fine with the latest version of dependencies. Whenever we pin them to something "known good" that might easily become outdated even thought we wouldn't really need a specific (old) version at that moment.

I certainly see specific packages/overrides as a way forward for the NixOS stable releases. On master we should just update the "real" expressions. This leads to a situation where we have to do some extra work during branch-off. Any thoughts?
