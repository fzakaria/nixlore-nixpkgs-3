From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utop fails to run
Date: Mon, 24 Apr 2017 05:11:59 +0000
Message-ID: <24496.c296526074@nixpkgs.nixlore.dev>
In-Reply-To: <24496@nixpkgs.nixlore.dev>
References: <24496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24496#issuecomment-296526074
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wrapProgram` helper by default runs `exec -a $0 .../.utop-wrapped`. I can avoid this issue by running `exec .../.utop-wrapped`, i.e. just removing the `-a $0` part.

This can be accomplished be invoking `wrapProgram --argv0 "" ...`.
