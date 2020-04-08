From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: warn on GitHub/GitLab ref archives
Date: Wed, 08 Apr 2020 17:27:34 +0000
Message-ID: <32999.c611088641@nixpkgs.nixlore.dev>
In-Reply-To: <32999@nixpkgs.nixlore.dev>
References: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999#issuecomment-611088641
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@exFalso `fetchurl` `sha256` is a checksum of `.tar.gz` archive rather than checksum of its content. When GitHub drops `.tar.gz` archive from its cache and rebuilds it, its checksum changes, despite the fact that content (and as a result, its checksum) stays the same. If you prefer `fetchurl`-like interface, use `fetchzip`, otherwise use `fetchFromGitHub` ^^
