From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Thu, 15 Jun 2017 16:50:40 +0000
Message-ID: <26580.rc122253987@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122253987
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/compiler.patch b/pkgs/development/python-modules/Theano/compiler.patch
> @@ -0,0 +1,16 @@
> [...]
> + 
> +-param = "g++"
> ++param = "@g++@"
> + 
> + # Test whether or not g++ is present: disable C code if it is not.
> + try:
> +-    rc = call_subprocess_Popen(['g++', '-v'])
> ++    rc = call_subprocess_Popen(['@g++@', '-v'])

Directly using `g++` is indeed not going to work because with Nix we wrap our compilers as you've noticed. So its likely best here to just use `stdenv.cc` (though that might not be ideal on Darwin since they use LLVM).
