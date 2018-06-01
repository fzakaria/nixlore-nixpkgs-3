From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 01 Jun 2018 05:49:54 +0000
Message-ID: <41261.c393767495@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-393767495
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Cannot wrap '/nix/store/1n59kgfdc0x8w6xjpr58ymccaflkkz7i-mininet-2.2.2/bin/mn' because it is not an executable file` was because the file didn't exist. I fixed it.

Nevertheless I found a behavior that doesn't seem normal anymore, like I would expect toPythonApplication to work on a pythonPackage @FRidh :
If you try to build
` toto= pythonPackages.toPythonApplication (pythonPackages.libxml2));`
it will give out the store path of the original libxml2 package  `/nix/store/2smihv5941z5wvyiblqs026snkj2wb32-libxml2-2.9.7-bin` instead of the path of the pythonPackage `/nix/store/lqqg9npvk4w4x89af71gvnb7bazr6xvq-libxml2-2.9.7-py`.
