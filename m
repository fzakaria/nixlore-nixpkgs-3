From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nox: Do not wrap
Date: Sun, 11 Jan 2015 11:36:00 +0000
Message-ID: <5673.c69491390@nixpkgs.nixlore.dev>
In-Reply-To: <5673@nixpkgs.nixlore.dev>
References: <5673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5673#issuecomment-69491390
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch. This is a remnant from before 1.8 was released. Since nox required it, there was an explicit dependency to nixUnstable. But since this is over, I guess we just assume that nix is available (that doesn't seem to be a crazy assumption).

That didn't work in non-nixos installs, where nix is not necessarily the one from nixpkgs.
