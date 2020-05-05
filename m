From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Tue, 05 May 2020 12:34:13 +0000
Message-ID: <67704.c624028276@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-624028276
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There might be a regression with the GTK wrapper for sway, @primeos what do you think of this?

Don't know. I'm not using the GTK wrapper so far, but from this issue it looks like the GTK wrapper never fixed this problem.

From this thread it looks like we could e.g. solve this issue by adding `gsettings-desktop-schemas` to the build inputs of Sway's `wrapper.nix` (if `withGtkWrapper = true`). But I'm not sure what the best/preferred way to solve this is. Might e.g. be worth it to have a quick look at the X11 and GNOME modules and/or cc the team (or maybe the links from https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-563344512 are already clear enough, I didn't have a closer look). A PR would be nice :) Thanks and good luck ;)
