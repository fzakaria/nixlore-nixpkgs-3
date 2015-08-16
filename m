From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Splitting Calligra Suite into multiple packages
Date: Sun, 16 Aug 2015 18:11:22 +0000
Message-ID: <9238.c131598270@nixpkgs.nixlore.dev>
In-Reply-To: <9238@nixpkgs.nixlore.dev>
References: <9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9238#issuecomment-131598270
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really all depends on Calligra's build system. If it supports building the programs separately, it should be easy. If it doesn't support building them separately, but it will install them to different locations, you can use multiple outputs. If it doesn't support either mode, you'll have to resort to patching the build system. If the build system is CMake, you can try building subdirectories of the whole package by giving an explicit target to the `cmake` command; I have had (limited) success with that approach.
