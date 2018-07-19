From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 02:59:57 +0000
Message-ID: <43531.c406139300@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406139300
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  That could explain the inconsistency I was seeing.  Particularly, if I built my http://github.com/rotaerk/vulkanTest project with nix-build, the resulting binary contained RUNPATH, and ran fine.  But if I built it using `cabal build` from within a nix-shell, the resulting binary contained RPATH, and threw some `libGL: undefined symbol` error an runtime.

This ultimately was made to work _without_ my binutils patch (leaving the RPATH in place) just by switching NixOS to nixos-unstable-small.  I believe this is because it brought the OpenGL driver provided by NixOS up to a version that was in sync with the one in my targeted nixpkgs.  But the issue with binutils still stands, regardless, and was a convenient accidental discovery.
