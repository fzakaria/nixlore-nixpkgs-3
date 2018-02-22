From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xarchiver fails to open a zip file due to missing binary `zipinfo`
Date: Thu, 22 Feb 2018 05:14:41 +0000
Message-ID: <34933.c367569971@nixpkgs.nixlore.dev>
In-Reply-To: <34933@nixpkgs.nixlore.dev>
References: <34933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34933#issuecomment-367569971
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a changeset here: https://github.com/emmanuelrosa/nixpkgs/commit/c7078ed34fc1b5615503be50facc9191b5877637

But.. it's missing support for xz, arj, rpm, and dep. xz because I just realized I forgot to add it, arj because `unarj` failed to build. rpm and dep because I could not figure out which packages to use; I looked through the xarchiver source code but could not find the commands it uses.

I added `coreutils` because it uses `dd` for some operations.
