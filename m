From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Fri, 30 Aug 2019 05:43:41 +0000
Message-ID: <66550.c526464871@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#issuecomment-526464871
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr That seems a lot less clear as to what it is actually doing, though, because the difference between `mkDerivation` and `stdenv.mkDerivation` is not apparent to someone reading the derivation expression. Even assuming they're familiar with `libsForQt5.mkDerivation`, they still need to either check the call site or make the *assumption* that `libsForQt5.callPackage` was used there.

Actually, I guess that's more of an issue with the 'use a custom deriver' approach in general.
