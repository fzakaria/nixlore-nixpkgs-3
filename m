From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cocoapods update script prompts for password to write to system RubyGems
Date: Sat, 09 Feb 2019 04:22:52 +0000
Message-ID: <55461.c462012238@nixpkgs.nixlore.dev>
In-Reply-To: <55461@nixpkgs.nixlore.dev>
References: <55461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55461#issuecomment-462012238
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at this again, I'm pretty sure the "system RubyGems" it means is writing to the nix-installed ruby, and I don't know why I didn't realize this earlier but the nix-installed ruby is of course marked as not writable so I don't corrupt my own store.

So I guess this is a problem with the script, it's trying to install gems globally instead of vendoring it into a local directory. Not that it actually needs to install the gems at all, it just needs to update the lockfile.

From the fact that this script takes an optional `clean` argument I assume it was expecting to install the gems into `~/.gem`.
