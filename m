From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 12:55:08 +0000
Message-ID: <12474.c172844801@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172844801
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm using this for my minimal Nix-based containers — I'd like to prevent accidentally pulling in coreutils. In addition, I've found that the build chroot still occasionally ends up requiring `/usr/bin/env`, and the same applies.
In addition: the things that rely on `/usr/bin/env` should only be using it for this one rather simple case. I'd like to ensure it won't be used for anything else.
