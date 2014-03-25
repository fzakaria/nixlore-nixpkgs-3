From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Tue, 25 Mar 2014 11:00:09 +0000
Message-ID: <2020.c38551557@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38551557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I propose to use `replaceDependency` to avoid rebuilds (the stuff is supposed to be ABI-compatible).
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependency.nix

Reasons:
- global library overrides are fragile (mismatching versions, etc.);
- wrapping everything sucks, and each machine will typically use only one of the two possibilities (with or without subpixel rendering);
- it's fast -- it stresses HDD most.

I didn't look yet much into the details of `replaceDependency` implementation; we may want to improve it when used so massively. If this is agreed, two questions remain:
- Will the rewriting be done on Hydra? _(double space usage, otherwise probably negligible additional build time)_
- If not, we have to do it on clients and it becomes important which way we do the rewriting? _(most will want patented stuff, but that way others would have to download the patented binaries to get the patent-free ones, which might be illegal)_
