From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Thu, 01 Aug 2019 00:14:37 +0000
Message-ID: <65698.c517068751@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-517068751
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I recall reading about `DynamicUser` it was explicitly stated as a goal that it be able to handle seamless transitions for existing systems (I believe their particular approach is just to treat it as if DynamicUser weren't set if the user already exists on the system?). Certainly yeah stuff to test, just wondering since it seems like it may be unnecessary to keep many of them reserved for the future, which could widen the range of usable system IDs further.

(though systemd is meant to handle the transition, if nixos removes deleted users from passwd that may or may not cause problems; really depends on whether StateDirectory= is the whole story or not for a given service I guess? but even then if it's fine and then you tried rolling back... poof?)
