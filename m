From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Fri, 09 Aug 2019 12:28:07 +0000
Message-ID: <65314.c519899678@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-519899678
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Always requiring `stateVersion` has the benefit that a module that initially didn't need it and was enabled by the user will continue evaluating successfully even if it eventually does need it. If this was done with the module list thing, people could suddenly have to set `stateVersion` when they update their NixOS.

I feel like this is a band-aid like situation, we should just rip it off in one swoop by making `stateVersion` mandatory, which it should've been from the beginning. Once everybody has it set, we won't have to worry it again, no maintenance cost either.

@danbst That would be neat yeah, but I think that's something for the future. For most users whether the `stateVersion` check is done in the module or in `nixos-rebuild` doesn't make a difference, so there's no big cost to going with the former for now.
