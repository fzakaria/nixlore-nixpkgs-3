From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Sat, 02 May 2020 03:28:45 +0000
Message-ID: <85381.c622661988@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381#issuecomment-622661988
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Should both be combined?

Yes, they solve different problems.

>   the application re-spawning itself infinitely. 🤔

That's a separate problem. Does it show anything on the console when this happens?

A tip - stuff that keeps respawning can be difficult to kill, so if you run it in its own scope, you can kill the scope and be sure it goes down:

`systemd-run --user --scope the_binary`

And then followed by `systemctl --user stop name_of_scope`
