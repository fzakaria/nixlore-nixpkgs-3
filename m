From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: doesn't update when modifying rev
Date: Fri, 01 Jul 2016 13:53:35 +0000
Message-ID: <16645.c229952704@nixpkgs.nixlore.dev>
In-Reply-To: <16645@nixpkgs.nixlore.dev>
References: <16645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16645#issuecomment-229952704
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `fetchgit` returns a "fixed-output derivation", meaning its store path is determined only by the expected hash and the `name` attribute. When `rev` is `refs/tags/*`, `rev` is not included in `name` (see `urlToName` in `pkgs/build-support/fetchgit/default.nix`), so you don't get a rebuild.
