From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Thu, 21 Nov 2019 10:47:37 +0000
Message-ID: <72074.c557028586@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-557028586
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else is wondering how this actually hangs together after reading the nix PR (which only talks about a JSON file, not something that bash supports terribly well):

nix also produces an `.attrs.sh`, which exposes the same JSON in a bash-y way (added in https://github.com/NixOS/nix/commit/2d5b1b24bf70a498e4c0b378704cfdb6471cc699). Many of the diffs here source that file, but it was unclear to me where it came from.
