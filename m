From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Thu, 04 Apr 2019 15:58:18 +0000
Message-ID: <58632.r222855522@nixpkgs.nixlore.dev>
In-Reply-To: <58632@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#pullrequestreview-222855522
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build is failing on Darwin.

EDIT: The build is failing because you are trying to modify a patch that was downloaded with fetchpatch. fetchpatch is just another derivation, and the $out of it is immutable.
