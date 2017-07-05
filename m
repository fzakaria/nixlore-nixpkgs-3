From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Wed, 05 Jul 2017 06:30:22 +0000
Message-ID: <26600.c313011824@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-313011824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered that approach, but only as wrappers used *exclusively* during nix builds (i.e. injected by stdenv) and not in the user-visible utilities.  One advantage would be portability, unlike seccomp, and we wouldn't need to patch individual packages (but that part is mostly done now :).
