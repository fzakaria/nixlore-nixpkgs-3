From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: apx
Date: Thu, 24 Dec 2026 12:58:22 +0000
Message-ID: <606868.c8033671537@nixpkgs.nixlore.dev>
In-Reply-To: <606868@nixpkgs.nixlore.dev>
References: <606868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606868#issuecomment-8033671537
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this!

Looking at the diff, I suspect this might be caused by Go's non-deterministic map iteration order when generating Fish completions.

One place worth investigating is go-cli-builder/v2, particularly the iteration over node.Flags and node.Children in writeFishCompletions().

If that's indeed the cause, sorting the map keys before iterating over them should make the generated output deterministic.

A potential workaround in nixpkgs could also be:

LC_ALL=C sort -o apx.fish apx.fish

However, we should verify that sorting the generated completion commands doesn't introduce any unintended side effects. An upstream fix would probably be preferable.

For transparency, I prepared this response with the help of GPT 6.3 Astra. I'm currently away from my computer and don't have time to work on a fix over Christmas, so I haven't been able to independently verify or test this hypothesis yet.

Hopefully this provides a useful starting point for further investigation.

Merry Christmas! 🎄
