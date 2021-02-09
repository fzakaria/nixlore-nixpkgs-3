From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Tue, 09 Feb 2021 13:58:22 +0000
Message-ID: <15690.c775956795@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-775956795
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your earlier comment may be worth considering

> If an IO timeout in syslinux is actually the problem, patching syslinux might solve the problem, but that seems like something you'd want to avoid for the boot test.

This means we don't test one failure mode, but we still test many other usb-specific failure modes.
I don't think this timeout is a problem in practice anyway, or we could just ship a syslinux with an increased timeout.

Are you familiar with `syslinux`?
