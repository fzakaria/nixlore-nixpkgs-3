From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Mon, 28 Oct 2019 08:20:40 +0000
Message-ID: <64560.c546839272@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-546839272
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this myself, and so far, it looks like what @teto said in https://github.com/NixOS/nixpkgs/pull/64426 about needing custom overrides for different extensions is true.

From what I've been able to find out by reading sources, it looks like coc looks for extensions from its package.json file, the `coc-extensions` subdirectory under the user's vim home path, and the vim runtimepath (or "rtp"). The extensions are getting loaded into the rtp, but one problem is that not all of them are usable in their current state. For example, [coc-prettier](https://github.com/neoclide/coc-prettier)'s entry point is `lib/index.js`, which needs to be compiled by Webpack, but the package provided by Nix is the unprocessed source code.
