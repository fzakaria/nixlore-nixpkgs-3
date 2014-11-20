From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] First attempt at fixing haskell packages collision issues with native ghc packages.
Date: Thu, 20 Nov 2014 13:33:39 +0000
Message-ID: <5060.c63808022@nixpkgs.nixlore.dev>
In-Reply-To: <5060@nixpkgs.nixlore.dev>
References: <5060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5060#issuecomment-63808022
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone knows if there are projects to solve this kind of problem in a declarative way at the package manager level? 

In essence, the whole issue is that some packages ships built-ins with other packages which are to be externalized as well and that these packages (same name, same version, same file name, same identifiers) are also available individually. Necessarily this leads to conflicts. Should a package
make the assumption that this problem does not exist?

What if one could instead describe the _to be externalized_ list of built-in subpackage delivered with a given package and that the package manager would recognize this listing in a generic way. Couldn't
it use some kind of (customizable) default policy to do something similar to what I do here, but
instead at the moment of combining package outputs sets?
