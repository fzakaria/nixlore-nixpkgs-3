From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Mon, 03 Apr 2023 13:14:06 +0000
Message-ID: <44372.c1494305478@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-1494305478
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > emacs in withMacports = true;: https://github.com/orgs/NixOS/teams/emacs could you enlighten us?
> 
> I don't have a short and sweet explanation, but more context can be found at #127902.

It seems like a packaging mistake: UniformTypeIdentifiers/UniformTypeIdentifiers.h seems to come from a macOS framework: UniformTypeIdentifiers.framework.
The patch mentioned here: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-921941925 seems to fix the compilation issue and let us drop the old LLVM requirement I believe.

Of course, it may not fix the underlying issue.
