From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: use latest poppler, use gtkspell2, drop `-fpermissive`
Date: Sat, 02 Nov 2019 09:11:22 +0000
Message-ID: <72491.c549025805@nixpkgs.nixlore.dev>
In-Reply-To: <72491@nixpkgs.nixlore.dev>
References: <72491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72491#issuecomment-549025805
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observation: `gtkspell2` depends on `enchant` which has failed on Darwin for exactly a year (OK, a year without a few hours). It has been marked as unsupported on `x86_64-darwin`. I think as `gtkspell2` is an added feature and we used Inkscape fine without it, adding the feature only on Linux platforms first should be fine (and will unbreak ofBorg eval).
