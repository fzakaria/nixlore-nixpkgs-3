From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Sat, 02 Nov 2019 00:15:42 +0000
Message-ID: <64560.c548990037@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-548990037
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that I've figured out a general path forward.

(All? Most?) Coc extensions are NPM packages. At least, the ones that I need for my use case are NPM packages, and they're broken because they're not being properly built by the code in `generated.nix`. They're instead exposing the raw source code, which sometimes is in TypeScript, doesn't have necessary artifacts, etc.

My proposed approach is two steps:

1. Add all necessary underlying NPM packages to `nodePackages`, then
2. Fix the extensions within `vimPlugins` using `overrides.nix`

I've opened a PR for the `nodePackages.coc-prettier` extension here: https://github.com/NixOS/nixpkgs/pull/72501. ~Once it's merged, I'll open a PR for the vim plugins side.~ I've opened a PR for `vimPlugins.coc-prettier` here: https://github.com/NixOS/nixpkgs/pull/72506
