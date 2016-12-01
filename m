From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl and picolisp updates and improvements
Date: Thu, 01 Dec 2016 08:30:03 +0000
Message-ID: <20809.rc90401493@nixpkgs.nixlore.dev>
In-Reply-To: <20809.patch.97b9c5407968@nixpkgs.nixlore.dev>
References: <20809@nixpkgs.nixlore.dev> <20809.patch.97b9c5407968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20809#discussion_r90401493
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/bootstrap.nix b/pkgs/development/compilers/sbcl/bootstrap.nix
> @@ -23,7 +23,6 @@ let
>        sha256 = "0sp5445rbvms6qvzhld0kwwvydw51vq5iaf4kdqsf2d9jvaz3yx5";
>      };
>      armv6l-linux = armv7l-linux;
> -    x86_64-solaris = x86_64-linux;

I think Illumos has some basic Linux ABI compatibility. So I think `solaris` bootstrap can be either switched to a native Solaris-targeted binary or left as-is.
