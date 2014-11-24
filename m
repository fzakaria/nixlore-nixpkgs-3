From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adopt a new naming scheme to better allign with upstream:
Date: Mon, 24 Nov 2014 18:24:32 +0000
Message-ID: <5113.c64239048@nixpkgs.nixlore.dev>
In-Reply-To: <5113@nixpkgs.nixlore.dev>
References: <5113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5113#issuecomment-64239048
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The complete NixOS package will be called faust too, but internally it'll be using faust-compiler.

Reason:

faust has quite a lot of optional dependencies, see http://faust.grame.fr/index.php/documentation/references/12-documentation/reference/52-arch-files-reference-art
Most people will only use a subset of these, so people on irc suggested I make two packages.
The other package will depend on this one, and have (most of) the rest of it's dependencies optional.
