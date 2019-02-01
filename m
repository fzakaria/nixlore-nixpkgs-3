From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-derivation: fix position in trace
Date: Fri, 01 Feb 2019 11:20:48 +0000
Message-ID: <54801.c459691138@nixpkgs.nixlore.dev>
In-Reply-To: <54801@nixpkgs.nixlore.dev>
References: <54801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54801#issuecomment-459691138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of 1. giving a default value `""` to an absent `name` attribute (line 15) and then 2. check whether the `name` attribute was given or not by comparing it to the default value (lines 180 and 187);
why not: don’t give a default value to `name` and check its presence using `attrs ? name`.

(Referring to file `pkgs/stdenv/generic/make-derivation.nix`.)
