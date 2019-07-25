From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1 init: fix debug menu
Date: Thu, 25 Jul 2019 15:30:04 +0000
Message-ID: <65379.c515091625@nixpkgs.nixlore.dev>
In-Reply-To: <65379@nixpkgs.nixlore.dev>
References: <65379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65379#issuecomment-515091625
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Sorry, didn't explain it better: the problem is that in the menu we say "press key" but actually user has to enter e.g. `i` _and_ press RET because we read line, not a character.

`exec` is a small optimization; I noticed it when I tried to understand what's wrong reading busybox FAQ.

EDIT: Actually I think without `exec` interactive shell won't work at all because it won't be the session leader.
EDIT2: I tested it and it works without `exec` too, so this is just an optimization.
