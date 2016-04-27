From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 03:17:12 +0000
Message-ID: <14994.c214959165@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214959165
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg such a review makes sense. If there are `simple` services that are not actually ready upon `exec()`, that's a bug waiting to happen. Using `simple` wherever possible makes sense, but breaking unit ordering is a concern. 

Waiting for the ssh-agent socket to appear means the unit will at least be closer to a true "ready" state, but I'm not familiar enough with ssh-agent to say whether that's acceptable. It's more code to accomplish what the previous definition did out of the box, though.
