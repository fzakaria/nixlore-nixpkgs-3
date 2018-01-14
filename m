From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Sun, 14 Jan 2018 21:07:49 +0000
Message-ID: <33589.c357542521@nixpkgs.nixlore.dev>
In-Reply-To: <33589@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#issuecomment-357542521
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in laziness of derivation attributes #33057 conflicted this, and it makes me wonder why you chose to do this warning so strictly.  I think it's just another way of broken-ness and would better be evaluated in the same "cases" (i.e. with the same "laziness").  Maybe it would even be worth to move it to `./check-meta.nix`, even though it's not about meta &ndash; but we haven't checked anything else so far, so perhaps just the name doesn't fit.
