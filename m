From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: every firefox build gets its own profile by default (FF67+)
Date: Tue, 02 Jul 2019 19:02:18 +0000
Message-ID: <58923.c507805137@nixpkgs.nixlore.dev>
In-Reply-To: <58923@nixpkgs.nixlore.dev>
References: <58923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58923#issuecomment-507805137
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the more general solution has been merged into Firefox and will be deployed with 68+. 

From https://bugzilla.mozilla.org/show_bug.cgi?id=1528082

> Tested the implementation using latest Firefox 69.0a1, Firefox 68.0b14, Firefox 68.0 ESR (intermediary build from treeherder) on Ubuntu 18.04, macOS 10.14 and Windows 10 x64.
The dedicated profiles feature is off when MOZ_LEGACY_PROFILES is set to 1 at environment level, while the downgrade protection is still enabled. 

Probably should coordinate a change to that environment variable name with the release of 68, though it looks like the SNAP version would work for a while after as well.
