From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 14:05:49 +0000
Message-ID: <35005.c366243883@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366243883
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the "choppy audio in WebRTC" has a bug number on the bugtracker?

I disagree with the direction. I think we should _remove_ pulseaudio from the closure and fix firefox like #34822 does for output.
The fix is simple: replace all `config.pulseaudio or true` with `configu.pulseaudio or false` in nixpkgs.

Please don't push broken software onto everyone!
