From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove mumble JACK patch
Date: Sat, 04 Jan 2020 02:40:09 +0000
Message-ID: <76920.c570749845@nixpkgs.nixlore.dev>
In-Reply-To: <76920@nixpkgs.nixlore.dev>
References: <76920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76920#issuecomment-570749845
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JACK works with ` nix-shell -p '( with import <unstable> { config.mumble.jackSupport = true; }; mumble.overrideAttrs (old: { patches = []; }))'`, therefore the patch can be removed.
