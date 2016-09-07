From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Wed, 07 Sep 2016 18:32:46 +0000
Message-ID: <18390.c245374880@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-245374880
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there was an error, it should have happened before the
`Sep 07 11:00:00 Larry slim[1006]: pam_unix(slim:session): session closed for user rasen`..
I'm surprised this happend exactly at `11:00:00`, can you see a pattern for the time (always full hour or even always 11:00)?
Also it may be interesting if `systemd status` reports failed units or queued jobs after `nixos-rebuild` before this happens.
