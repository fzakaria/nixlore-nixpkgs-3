From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 18 Dec 2016 22:14:55 +0000
Message-ID: <21268.c267850894@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-267850894
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I don't know if your pull request does this yet, but the `overrides` from the vanilla stdenv should get applied to the final stdenv (the one that can cross-compile things).  Otherwise, packages like zlib will change just because the crossSystem argument is supplied.  I thought I would mention that because it might have a bearing on the architecture you are making, which I have not really taken the time to understand yet.
