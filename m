From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 21 Oct 2015 05:38:51 +0000
Message-ID: <10421.c149788763@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-149788763
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what it seems like is that even with the patches, I have to add `shared_mime_info` explicitly to `systemPackages` for Fancy to work at all.  It's not enough for it to be a dependency.  Odd, perhaps Claws is looking in system paths still (although I don't know yet what for).  (Didn't check if it worked in a user environment vs. `systemPackages`.)

For the TLS/SSL message, I created a test message containing some `https://...`s and don't see that message, but nor do HTTPS images load.  @vcunat's suggestion worked, although glib crashed without access to gsettings schemas so I also added `gsettings_desktop_schemas` via `wrapGAppsHook` (<- is it right for me to use this for a non-Gnome app?).  khumba@a33d38c is the patch.  @wedens, would you be interested in testing this out?  (Fetch and checkout that commit in a Git repo then `nix-env -f /path/to/repo.git -iA clawsMail`.)
