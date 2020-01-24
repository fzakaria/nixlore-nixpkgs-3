From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.llfuse: darwin support, use in borgbackup
Date: Fri, 24 Jan 2020 19:31:08 +0000
Message-ID: <78429.rc370805303@nixpkgs.nixlore.dev>
In-Reply-To: <78429.rc370804567@nixpkgs.nixlore.dev>
References: <78429@nixpkgs.nixlore.dev> <78429.rc370804567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78429#discussion_r370805303
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -11,9 +11,22 @@ buildPythonPackage rec {
>      sha256 = "1j9fzxpgmb4rxxyl9jcf84zvznhgi3hnh4hg5vb0qaslxkvng8ii";
>    };
>  
> +  patches = [
> +    # Assumes that the osxfuse kernel extension is installed to test
> +    # against. Due to an implementation bug in the tests, actually
> +    # errors white loading the test suite.

Yeah, oops.
