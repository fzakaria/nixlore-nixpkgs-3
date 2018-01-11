From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Thu, 11 Jan 2018 14:23:56 +0000
Message-ID: <33297.c356948407@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#issuecomment-356948407
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There must be a bug in the package set; there is no way that adding O(10) packages should increase memory use that much!

Hm, it's actually more like O(100) packages because of needing to build libraries with every version of Qt for compatibility. In the long term, I would like to take advantage of the Qt ABI to re-link everything against our latest Qt version; this would drastically cut down on the number of libraries there are to build. In the short term, I think I will just remove `recurseIntoAttrs` from `libsForQt5`.
