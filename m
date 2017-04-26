From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to pass crossSystem as an argument to nix-build
Date: Wed, 26 Apr 2017 00:46:07 +0000
Message-ID: <25215.c297205720@nixpkgs.nixlore.dev>
In-Reply-To: <25215@nixpkgs.nixlore.dev>
References: <25215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25215#issuecomment-297205720
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually how nix handles `--arg` which I'd consider a bug. The function in `impure.nix` doesn't have `crossSystem` as an explicit named parameter but rather has `{ ... } @ args:` and Nix doesn't know how to pass `--arg`s to those, for some reason.
