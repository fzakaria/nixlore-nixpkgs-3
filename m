From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildenv: support very long `paths`
Date: Thu, 15 Oct 2015 13:14:19 +0000
Message-ID: <10400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10400
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/9757, given that patch https://github.com/NixOS/nixpkgs/issues/9757#issuecomment-148375748 is applied. The size limit for passing via environment is selected somewhat arbitrary (it's highly platform-specific and stack size specific as far as I remember).
It causes a mass rebuild for my system; I assume it would for others.

NOTE: I don't know Perl and have been mostly following solutions from the Internet, so this might be ugly; any fixes from Perl practitioners would be very appreciated!

cc @vcunat @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10400
base-commit: 80b1f3378d38c8c9bf7a21d2b5a16519f30314b4
