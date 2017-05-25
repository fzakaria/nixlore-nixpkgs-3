From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 21:10:45 +0000
Message-ID: <26094.c304125713@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304125713
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now using `graphical-session.target`. Works just like `graphical.target`. I'm also using `partOf` now because this will ensure the services get stopped when `graphical-session.target` is stopped. This ensures X services are terminated even if a user is still logged in on another TTY. `systemd.special(7)` also recommends this. :)

Will squash and fix commit description before merging. I'm also in the process of converting and testing all remaining user services that depend on X.
