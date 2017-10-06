From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-wrapper: add `--no-assert` to skip assertExecutable()
Date: Fri, 06 Oct 2017 18:08:23 +0000
Message-ID: <30161.c334829830@nixpkgs.nixlore.dev>
In-Reply-To: <30161@nixpkgs.nixlore.dev>
References: <30161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30161#issuecomment-334829830
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure the name is ideal as it doesn't make it very clear what the flag changes

Suggestions welcome ;-)

> There is no way of wrapping a program with --add-flags --no-assert without also triggering the no-assert behaviour

This is solvable but I'm not sure if it's worth the complexity. You'd have to postpone the `assertExecution()` call until all arguments have been evaluated.
