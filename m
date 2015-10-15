From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch stdenvs to pure-darwin
Date: Thu, 15 Oct 2015 12:54:32 +0000
Message-ID: <10187.c148376177@nixpkgs.nixlore.dev>
In-Reply-To: <10187@nixpkgs.nixlore.dev>
References: <10187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10187#issuecomment-148376177
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably due to:

```
pkgs/stdenv/pure-darwin/default.nix:{ system      ? builtins.currentSystem
pkgs/stdenv/pure-darwin/make-bootstrap-tools.nix:{system ? builtins.currentSystem}:
```
