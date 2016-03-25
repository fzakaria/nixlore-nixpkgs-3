From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Fri, 25 Mar 2016 19:35:12 +0000
Message-ID: <14000.c201448121@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-201448121
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> so this should finally remove the distinction between using foo and pkgs.foo in the inside of the file :-)

Mainly, yes, but with the security branch which is coming we should default to `pkgs.foo` for dependencies, and default to `self.foo` for statically linked packages, or for overridden packages.

> Maybe it would be useful to have a variant of the // operator that would throw an error on collision instead of overriding...

I guess we could add a check for that as part of the `aliases.nix` file.
