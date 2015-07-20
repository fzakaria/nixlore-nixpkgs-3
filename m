From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to build (QT incompatibility?)
Date: Mon, 20 Jul 2015 11:12:46 +0000
Message-ID: <7897.c122852357@nixpkgs.nixlore.dev>
In-Reply-To: <7897@nixpkgs.nixlore.dev>
References: <7897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7897#issuecomment-122852357
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is because it tries to access network during build, which we disallow. Downloads in nix need to be separate in a `fetchurl` or similar fixed-output derivation.
