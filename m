From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clisp-2.49 doesn't work with PaX on nixos-unstable
Date: Wed, 30 Nov 2016 04:35:10 +0000
Message-ID: <17713.c263780903@nixpkgs.nixlore.dev>
In-Reply-To: <17713@nixpkgs.nixlore.dev>
References: <17713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17713#issuecomment-263780903
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, perhaps it's the combination of dynamic modules and executable stack. Re-compiling against a libffcall with non-executable stack fixes the Nixpkgs clisp for me. Testing reverse deps now, will push the updated libffcall if nothing breaks, might resolve this.
