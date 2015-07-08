From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Wed, 08 Jul 2015 14:36:58 +0000
Message-ID: <8560.c119603036@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-119603036
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, added stripping of everything except .nexe file, and changed to only add disable_glibc=1 if we're building with NaCl.

I also looked into the possibility of moving the NaCl stuff out of common.nix, but I'm not sure it's possible. If NaCl is to be used, the main browser must be built with it. I do not think it is possible to build the browser without NaCl, then drop in the NaCl runtime + plugin later.
