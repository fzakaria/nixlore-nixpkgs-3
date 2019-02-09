From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sat, 09 Feb 2019 21:36:19 +0000
Message-ID: <54525.c462081475@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-462081475
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue being that _most of the time not adding the hook works fine_. There wouldn't be much of a developer experience (DX?) issue if it failed noisily in all circumstances when the hook is missing.

@samueldr 
I agree that a solution which requires no developer intervention--or is at least noisy about needing developer intervention--provides a better experience. Despite that, a number of Qt application maintainers are already rolling their own wrappers. I realized--thanks to @peterhoeg's remark above--that we could simply include the hook in `mkDerivation`; would that satisfy?
