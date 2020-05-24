From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sun, 24 May 2020 23:27:28 +0000
Message-ID: <83630.c633315826@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-633315826
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't sure if I should put it in the release file or not. Are you recommending that I do?

I guess it makes sense? I don’t have a good overview on when these are run, probably before advancing channels.



> Or should I just put it in `installShellFiles.passthru.tests`?

Ah, I wasn’t aware `installShellFiles` (or more generally anything created by `makeSetupHook` was an actual derivation.

In that case, let’s go for the `passthru.tests`
