From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Thu, 21 Sep 2017 01:10:21 +0000
Message-ID: <29039.c331022569@nixpkgs.nixlore.dev>
In-Reply-To: <29039@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#issuecomment-331022569
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents are that pkg-config is a fundamental enough thing that it should be available in every derivation.  The cross-compiling environments I have been making in [nixcrpkgs](https://github.com/DavidEGrayson/nixcrpkgs) use pkg-config as the primary way for one piece of software to find another (and there is no CC wrapper or Binutils wrapper attempting to add dependencies to the compiler's search paths).

But I understand if you're not interested in that or if that's way outside of the scope of what you are trying to do here to get cross-compiling working.
