From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 11:01:08 +0000
Message-ID: <58147.c478235190@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478235190
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg runs for merge requests and uses different hardware. I enabled partial darwin sandboxing there to get an overview of what still needs fixing, like this case.

This explains it! Thank you! I've been pulling my hair out trying to figure out how 0.22 could ever have succeeded with sandboxing enabled on Darwin. The answer is that it wouldn't. It would fail just as it fails on my local machine.

@LnL7 do you have any insights into why these Darwin failures with ofborg manifest as "time outs" rather than actual sandbox errors which they are likely to be?
