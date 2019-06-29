From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Sat, 29 Jun 2019 16:58:07 +0000
Message-ID: <55413.c506971881@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-506971881
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is exactly the issue I have with the RFC as mentioned there, too. This kind of module definition shifts the whole maintenance burden to the user; instead of us doing the update once at the point when we update the package, each and every user has to start reading the documentation for every downstream update to check for incompatible settings. That is the point why we want to have rigidly defined options with proper types and documentation. Then users get notified of changes during evaluation and not by the service failing to start. Imagine being the administrator of a range of different servers running a lot of diverse software. We can help them a lot by allowing them to rely on us checking for breaking changes while updating the software and not have them need to check everything, every time they deploy everything. Also we have nice documentation which allows users to oftentimes not even need to go to each upstream documentation, but for smaller services have everything nicely documented in one central place, be it `man configuration.nix` or the nixos website.

Therefore in my opinion we should be adding each and every possible option to our modules and not starting to expand our use of catch-all options. I agree that it's fine to prefer that approach rather than not adding a module at all if it is to much work initially, but specifically in this case the work was already done and has just gotten chucked out. If it is to much burden on evaluation time and resources, we should not focus on getting rid of options but improving evaluation performance, most probably by only including the modules needed etc. Also there can always be maintainer scripts, generating the options, and that still is superior due to us having documentation and types and the user noticing removal and changes of options before something breaks!
