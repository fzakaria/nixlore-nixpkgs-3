From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 05 May 2015 18:23:21 +0000
Message-ID: <7701.c99166241@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-99166241
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be silly, but would it ease the transition if we took the existing `mkDerivation` and made it so that multiple-output derivations had a "synthetic" (lazily generated, obviously) `outPath` that acted like a `buildEnv` of the multiple outputs?
