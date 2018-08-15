From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 15 Aug 2018 11:16:12 +0000
Message-ID: <44720.c413167625@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413167625
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, now it nice and simple. However,

- The motivation behind @rycee's comment makes sense, providing a way to reset environment to the pristine one makes sense. I disagree with using login shells for that, though, as it makes things overly complicated.

- The motivation behind #30418 makes sense too, grepping /etc for environment is useful for newbies. I disagree with the implementation, though.

I think we can satisfy everyone by keeping the guard in the rc files (not in `setEnvironment`) and exposing `setEnvironment` as `/etc/environment` or something.

- Want manual reset? Source `/etc/environment`.

- Grepping /etc? It's there.

Thoughts?
