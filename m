From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable parallel building
Date: Wed, 22 Jan 2020 16:16:18 +0000
Message-ID: <78219.c577263613@nixpkgs.nixlore.dev>
In-Reply-To: <78219@nixpkgs.nixlore.dev>
References: <78219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78219#issuecomment-577263613
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Chromium currently builds in parallel by explicitly setting the `-j` option in the `buildPhase`, which will ignore the value of `enableParallelBuilding`:
> 
> https://github.com/NixOS/nixpkgs/blob/2f6c23c75d5b260214bcf3a864227c51e656f638/pkgs/applications/networking/browsers/chromium/common.nix#L289-L291

I missed that. Was trying to build in a virtual machine with 2 cores enabled and saw that only 1 was used. This explains why:
`@rycee Will you check if this will build? Thanks a lot`
