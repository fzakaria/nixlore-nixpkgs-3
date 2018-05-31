From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.DBDPg and thus Hydra fails to build
Date: Thu, 31 May 2018 09:39:19 +0000
Message-ID: <41199.c393474934@nixpkgs.nixlore.dev>
In-Reply-To: <41199@nixpkgs.nixlore.dev>
References: <41199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41199#issuecomment-393474934
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried some older revisions and it really looks like DBD-Pg tests _never_ worked in a sandbox. 
The package was last updated 2015. 

Bumping to current DBD-Pg 3.7.4 doesn't help either - it first results in an error about the socket path being too long, and after patching that the tests freeze at the same point as with 3.5.3.

So let's stick to 3.5.3 and just set `doCheck=false`.
