From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: add a debug-output to a few packages
Date: Fri, 13 Mar 2020 23:16:03 +0000
Message-ID: <80751.c598969049@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751#issuecomment-598969049
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra so your main issue with this is that `htop` (and similar pkgs in here) aren't something you usually need to debug?

The main purpose here is that I wanted to add debug symbols to a few packages I frequently use to be able to easily debug e.g. core-dumps. But I agree that this list is fairly arbitrary and we may want to select a few more (or different) packages.

But may I ask if there's any reason not to enable a `debug`-output on (more or less) every derivation in `nixpkgs`? Being able to load debug-symbols for a (possibly broken) package (if needed) from the binary cache is IMHO an incredible useful feature :)
