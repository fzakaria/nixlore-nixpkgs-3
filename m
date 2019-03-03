From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 14:00:41 +0000
Message-ID: <56785.c469025674@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469025674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a misunderstanding somewhere, possibly me not understanding what you mean/want.  If you provide your `builder = someScript`, it's _you_ (the builder) who defines anything around what it does (like "phases").  If you use stdenv's default builder, you have its phases where you may add `preFoo` or `postFoo` or redefine `fooPhase` &ndash; while retaining everything you don't touch.
