From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 20:49:11 +0000
Message-ID: <40039.c387201792@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387201792
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah `findInputs` mutates all these globals cause bash so it's very inconvenient to call more than once. Maybe try dredging up https://github.com/NixOS/nixpkgs/blob/master/lib/deprecated.nix#L211-L228 and updating it work as `findInputs` does today :D.

This won't be quite the same as there's a few cases of packages hand-modiying the propagated input files 🤮.
