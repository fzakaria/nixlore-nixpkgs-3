From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: put the whole /nix in OPAM_USER_PATH_RO
Date: Wed, 03 Apr 2019 23:23:15 +0000
Message-ID: <57118.c479693306@nixpkgs.nixlore.dev>
In-Reply-To: <57118@nixpkgs.nixlore.dev>
References: <57118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57118#issuecomment-479693306
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this change was still not enough,  /run/current-system/sw/lib is missing and opam won't find libraries there.

This works:
`--set OPAM_USER_PATH_RO /run/current-system/sw:/nix`
