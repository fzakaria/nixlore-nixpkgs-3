From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv fails when merging a directory with a broken symlink
Date: Thu, 19 Aug 2021 11:35:37 +0000
Message-ID: <82685.c901840963@nixpkgs.nixlore.dev>
In-Reply-To: <82685@nixpkgs.nixlore.dev>
References: <82685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82685#issuecomment-901840963
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that broken symlinks should not be silently removed when they need to be merged with another package's fs node.
Such a situation is best resolved by fixing the package with the broken link. Even if that's not an option for some reason, you can repackage it to remove the symlink.

As said, the messages have improved, so I don't think anything actionable is left.
