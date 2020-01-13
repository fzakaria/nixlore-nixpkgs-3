From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: requireFile and nix-prefetch-url disagree on where a file should be in the nix store
Date: Mon, 13 Jan 2020 11:59:30 +0000
Message-ID: <13624.c573629825@nixpkgs.nixlore.dev>
In-Reply-To: <13624@nixpkgs.nixlore.dev>
References: <13624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13624#issuecomment-573629825
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what was hit in #75561, with `nix-store --add <PATH>` and `nix-prefetch-url file://<PATH>` giving different paths/hashes.

EDIT: On closer inspection, I don't think so. That was a disagreement between `nix-prefetch-url` and `nix-store --add` (instead of the correct `nix-store --add-fixed`).
