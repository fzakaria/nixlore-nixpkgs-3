From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: don't try to figure out active targets ourselves
Date: Mon, 27 Feb 2017 10:40:08 +0000
Message-ID: <23224.c282685687@nixpkgs.nixlore.dev>
In-Reply-To: <23224@nixpkgs.nixlore.dev>
References: <23224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23224#issuecomment-282685687
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, this won't transitively start dependencies of targets that are pulled in by `default.target`. For example, I think this won't start new socket or timer units (pulled in by `sockets.target` and `timers.target`). I could be wrong though.
