From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: warn on rev archives, resolves #32999
Date: Tue, 23 Feb 2021 18:19:14 +0000
Message-ID: <48325.c784409998@nixpkgs.nixlore.dev>
In-Reply-To: <48325@nixpkgs.nixlore.dev>
References: <48325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48325#issuecomment-784409998
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is totally misleading warning.

1. `fetchurl` of "https://github.com/*/archive/*" keeps the tarball packed while `fetchFromGitHub` does unpack it 
2. as a side effect unpacking to Nix Store erases timestamps on the source files, breaking `$SOURCE_DATE_EPOCH` logic (https://github.com/NixOS/nixpkgs/issues/112595)

I could say that `fetchurl` behaves better in both aspects and should be preferred.

Anyway, `fetchFromGitHub` is not a replacement of `fetchurl`, they are much too different.
