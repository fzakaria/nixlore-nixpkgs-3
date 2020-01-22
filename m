From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable parallel building
Date: Wed, 22 Jan 2020 15:46:20 +0000
Message-ID: <78219.c577249038@nixpkgs.nixlore.dev>
In-Reply-To: <78219@nixpkgs.nixlore.dev>
References: <78219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78219#issuecomment-577249038
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium currently builds in parallel by explicitly setting the `-j` option in the `buildPhase`, which will ignore the value of `enableParallelBuilding`:

https://github.com/NixOS/nixpkgs/blob/2f6c23c75d5b260214bcf3a864227c51e656f638/pkgs/applications/networking/browsers/chromium/common.nix#L289-L291

Not directly applicable, but for ninja based builds parallel building is on by default:

https://github.com/NixOS/nixpkgs/blob/2f6c23c75d5b260214bcf3a864227c51e656f638/pkgs/development/tools/build-managers/ninja/setup-hook.sh#L6-L9

If chromium doesn't build in parallel for you, can you share more details about how you're building and your environment?
