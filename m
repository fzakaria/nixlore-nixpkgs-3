From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Mon, 15 Jul 2019 20:16:27 +0000
Message-ID: <64268.c511553000@nixpkgs.nixlore.dev>
In-Reply-To: <64268@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#issuecomment-511553000
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, thanks for reviewing!

FWIW: tests.systemd failed on aarch64-linux for the bot in the same way that it does on my machine for x86_64-linux. For me, it fails with or without these patches. But it doesn't fail for the bot on x86_64-linux. I don't understand why the `must fail: dumpe2fs /dev/vdb | grep -q "^Last mount time: *n/a"` step instead unexpectedly succeeds sometimes, but I don't think it has anything to do with this PR, so I'm ignoring it.
