From: "aklt" <aklt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Thu, 11 Aug 2016 19:39:53 +0000
Message-ID: <17650.c239268649@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-239268649
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a better build now also including generating the docs with xsltproc
(reaslly slow) but I cannot figure out a problem when I install the package.

I do `nix-build -A rox-filer` and when the build is complete I install with `nix-env -f . -iA -r rox-filer`
and run the `rox` command to see if it works as expected.  When doing this I can see that I
consistently get a previous build without the new updates I added.  Strange.

I have tried doing `nix-collect-garbage -d` but I can see that `/nix/store` contains two different
versions of rox-filer, one is the one pointed to by the result symlink and the other is the old build
I think.

How can I get rid of this old build.  I must be doing something wrong.
