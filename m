From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories created from fetchFromGitHub are not writable
Date: Tue, 29 Mar 2016 07:58:59 +0000
Message-ID: <14277.c202767818@nixpkgs.nixlore.dev>
In-Reply-To: <14277@nixpkgs.nixlore.dev>
References: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277#issuecomment-202767818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At best this feels like it should be considered a bug. At worst a big design flaw. Maybe I'm missing something because of how new I am to Nix expressions, but it seems like a major violation of DRY in any context.

@HittingSmoke: nix store contents doesn't change for derivations that have finished. (fetch\* are finished and fixed before building their dependants starts.) It's at the root of nix design, a feature, not a flaw. There are many advantages implied that we utilize. Perhaps the immutability isn't very convenient in the exceptional case of `fetchFromGitHub`, but adding those two lines doesn't seem so wrong to me.
