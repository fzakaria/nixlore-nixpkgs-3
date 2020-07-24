From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/displayManager: slimlock fix (#67350)
Date: Fri, 24 Jul 2020 10:32:40 +0000
Message-ID: <67751.c663475139@nixpkgs.nixlore.dev>
In-Reply-To: <67751@nixpkgs.nixlore.dev>
References: <67751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67751#issuecomment-663475139
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu did you close this because https://github.com/NixOS/nixpkgs/issues/67350#issuecomment-540223981 was a sufficient fix? I ran into the same issue - `loginctl lock-session` does not trigger `xss-lock` when run as a service because `XDG_SESSION_ID` is not set in the `systemctl` environment (I suppose idle hint management is broken too). I'd like to keep `xss-lock` as a service (and all the safety that comes with it) rather than launching it through `sessionCommands`. This PR does the trick and I also think it's tidy to do it the same way as home-manager does.

Would you consider reopening? Or, alternatively, would you mind if a created a new one based on it?
