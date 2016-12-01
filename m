From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl and picolisp updates and improvements
Date: Thu, 01 Dec 2016 08:49:38 +0000
Message-ID: <20809.rc90403816@nixpkgs.nixlore.dev>
In-Reply-To: <20809.rc90401493@nixpkgs.nixlore.dev>
References: <20809@nixpkgs.nixlore.dev> <20809.rc90401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20809#discussion_r90403816
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/bootstrap.nix b/pkgs/development/compilers/sbcl/bootstrap.nix
> @@ -23,7 +23,6 @@ let
>        sha256 = "0sp5445rbvms6qvzhld0kwwvydw51vq5iaf4kdqsf2d9jvaz3yx5";
>      };
>      armv6l-linux = armv7l-linux;
> -    x86_64-solaris = x86_64-linux;

My impression was that this line was added only because nixpkgs evaluation on that target was broken due to missing option attribute.  E.g. see https://github.com/NixOS/nixpkgs/issues/20254 which is similar case.

Instead of adding wrong attributes for every possible target, it is now fixed by the assert.

Are you saying that sbcl is intended to work on x86_64-solaris?
