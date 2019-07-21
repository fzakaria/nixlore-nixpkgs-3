From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 07:42:23 +0000
Message-ID: <60788.c513531485@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513531485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn2nix natively supports generating yarn.nix on the fly, but it requires IFD (import from derivation) functionality, which is disabled in Hydra builds. When you import .nix files from previous build outputs, that's IFD. All .nix files interpreted by Hydra need to be part of nixpkgs.
