From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Sat, 14 Mar 2020 02:56:03 +0000
Message-ID: <80379.c599001823@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-599001823
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's a big deal or not, but on 19.09 `upower` "just works"; on 20.03 it will segfault unless `services.upower.enable = true`.  I think this is a result of https://github.com/NixOS/nixpkgs/pull/73968, but haven't bisected it to verify.

Doesn't necessarily seem like a big problem (?), but perhaps worth calling out in the release notes more explicitly.
