From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 29 Nov 2018 20:01:39 +0000
Message-ID: <50876.c442973398@nixpkgs.nixlore.dev>
In-Reply-To: <50876@nixpkgs.nixlore.dev>
References: <50876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50876#issuecomment-442973398
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the main thing blocking staging-next is the `version` assert problem. There's two proposed fixes:

- There's https://github.com/NixOS/nixpkgs/pull/50364 which replaces `version` with `_version` in `nixos-version`'s derivation attrs.

- @matthewbauer made https://github.com/NixOS/nixpkgs/pull/51183 to fix the problem in general with less backward compatibility breakage.

If #51183 is a massive rebuild (not sure how changes to mkDerivation works or if ofBorg picks them up) I'd say we should merge #50364 here first, and wait for the next merge window to add #51183. If it's not a massive rebuild I'd say we go for #51183 directly. Does that sound fair?
