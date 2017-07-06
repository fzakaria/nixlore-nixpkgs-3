From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does stdenv need to be a derivation?
Date: Thu, 06 Jul 2017 16:14:19 +0000
Message-ID: <27178.c313444361@nixpkgs.nixlore.dev>
In-Reply-To: <27178@nixpkgs.nixlore.dev>
References: <27178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27178#issuecomment-313444361
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically stdenv has been an installable package that propagates the stdenv tools (e.g. gcc). So it was a convenient way to replicate stdenv in shells, predating `nix-shell`.

However this appears to be broken at the moment (`nix-support/propagated-user-env-packages` is empty).
