From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 12:40:07 +0000
Message-ID: <586.c18906096@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18906096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: currently we hardcode the /run/current-system path... but it should probably be a parameter like we don't hardcode /nix/store (in cases like yours one can't get binaries from hydra.nixos.org anyway).

These were just thoughts on a more systematic solution of similar problems on non-NixOS nixpkgs (while preserving binary compatibility with the NixOS nixpkgs). I'm certainly **not against merging** this. And anyway, I personally don't use nix on any non-NixOS machine anymore.
