From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Fri, 21 Apr 2023 17:31:16 +0000
Message-ID: <41180.c1518137110@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1518137110
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I peeked at `src/shared/mkfs-util.c`, and couldn't see any hardcoded `/sbin` paths anymore. Are you sure this is still an issue?

systemd-in-initrd should now also make use of `x-systemd.makefs` in case you use `autoFormat`, and `nixosTests.fsck-systemd-stage-1` does test that (thanks @ElvishJerricco).

I think this issue has been fixed, please shout if I'm wrong.
