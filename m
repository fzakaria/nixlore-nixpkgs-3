From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Thu, 15 Dec 2022 18:52:47 +0000
Message-ID: <16182.c1353557281@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-1353557281
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to have an empty `out` but have be at the second position or later in the `outputs` list because that list's order matters: The first output will be symlinked by nix-build etc. while all other ones are only accessible via the dedicated attributes.

If you want the bin output be the default (conventionally, you do), you need it to be at the first position in `outputs`.
