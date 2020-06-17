From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Wed, 17 Jun 2020 21:04:37 +0000
Message-ID: <85023.c645623972@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#issuecomment-645623972
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning dependencies in python is generally messy. For a python application we *could* get away with it, for a library we can't.

Probably should have caught this in the initial review: Is this really a library? Looks more like an application to me. Search https://nixos.org/nixpkgs/manual/ for "Building packages and applications" for more info.

Since upstream knows about it we could also
- wait for a fix there and apply the patch
- fix it for them, create a PR and *then* apply the patch.

Depending on how much work you want to invest.
