From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation indexes
Date: Tue, 18 Aug 2015 22:39:35 +0000
Message-ID: <9326.c132377125@nixpkgs.nixlore.dev>
In-Reply-To: <9326@nixpkgs.nixlore.dev>
References: <9326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9326#issuecomment-132377125
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove `share/doc`. It's kind of useless because it doesn't have a good browseable structure. And adding more stuff to the system profile does have a fairly significant cost. E.g. the symlink tree in /run/current-system/sw/ is already 73 MB on my system, and rebuilding it takes a significant amount of I/O.
