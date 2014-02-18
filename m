From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Tue, 18 Feb 2014 12:33:00 +0000
Message-ID: <1774.c35379780@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774#issuecomment-35379780
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strings can have a "context" (a list of dependencies) that also need to be equal for `==` to return true.  For instance, the string `${pkgs.bash}/bin/sh` will have the bash package as a dependency.
