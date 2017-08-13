From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:47:07 +0000
Message-ID: <28228.c322069590@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322069590
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either you're using overlays.nix, in which case imperative overlays management is effectively "off" (and the tool can know this), or you're not, and installation is never going to create it.

And my point is, that we should raise an error if both exist, such that if a bad install script create the other  file, the user can blame the script for introducing such error instead of blaming Nixpkgs for not reading the installed files.
