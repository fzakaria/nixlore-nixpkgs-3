From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playonlinux can't find libgobject
Date: Wed, 11 May 2016 06:02:58 +0000
Message-ID: <14914.c218369628@nixpkgs.nixlore.dev>
In-Reply-To: <14914@nixpkgs.nixlore.dev>
References: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914#issuecomment-218369628
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_core` is indeed not having a path to the library, just having the name of it. 
We should likely just patch the source and replace any reference to this library with the full path. This is done more often in python-packages.nix, though mostly when cffi is used.
See https://github.com/NixOS/nixpkgs/issues/7307
