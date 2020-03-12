From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Thu, 12 Mar 2020 01:03:15 +0000
Message-ID: <82158.c597954677@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-597954677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it was a suggestion. You're the author of the PR, so you can close it for yourself, if you agree. If you disagree, you can keep it open ;-)

I just wanted to clarify this PR (as it is currently) is about adding a `appimage-packages.nix` file, which is IMHO not the way we usually package packages in nixpkgs.

Creating nix packages from appimages is one of the many ways we obtain software, next to fetching from source and building, extracting binary tarballs, extracting debian packages, extracting snaps, … - while we of course prefer building from source where possible.

I don't think nixpkgs should be an appimage registry - hence my reservation against a `appimage-packages.nix` - but I think there might be some code duplication in how we extract from appimages, and moving some common code into a library function might be beneficial (and for the sake of clarity, that should probably go into another PR).
